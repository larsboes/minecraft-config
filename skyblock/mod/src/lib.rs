//! Sky Trees: resource trees, pots that grow them in one block, sieving and hammering, and islands.
//! Saplings and pots use vanilla's random ticks, blocks act on a
//! click, a crouch grows what is near, machines act when an item arrives, and a pot is read only when a hopper or pipe asks.
use mod_api::{
    ClientHost, ClientTickPostEvent, Host, PotentialSpawnsEvent, ScreenKeyPressedPreEvent, ScreenMouseButtonPressedPreEvent, ScreenMouseScrolledPreEvent, ScreenMouseDraggedPreEvent, ScreenMouseButtonReleasedPreEvent, EntityPlaceEvent,
    ScreenOpening, ScreenOpeningEvent, ScreenRenderPostEvent, PlayerBreakSpeedEvent, PlayerDestroyedBlockEvent,
    AttachmentCodec, AttachmentError, AttachmentType, BlockEntityOnLoadEvent, BlockEntityPart,
    BlockEntityRef, BlockClick, BlockGrowFeatureEvent, BlockKey, BlockPart, BlockState, BlockUpdateFlags,
    Command, Hand, RightClickBlockEvent, CommandArgumentValue, CommandSource, Compound, ContentsChangedEvent, Direction, Flow, Holder, Hooks, HostBlockStates, HostSide,
    HostTransaction, ITEMS, InteractionResult, ItemKey, ItemPart, RegisterCommandsEvent, RunModCommandEvent, UseItemEvent, ItemResource, ItemStack, LevelRandomHost,
    LevelRef, LevelWriteHost, ModContainer, PlayerLoggedInEvent, PlayerRespawnedEvent, PlayerToggleSneakEvent, RandomSource, RandomTickEvent, Registrar,
    RegistrationContext, ResourceHandler, ScheduledTaskEvent, ServerHost, ServerStartingEvent,
    SoundSource, Tag, Transaction, UseItemOnEvent, UseWithoutItemEvent,
};
use std::sync::{Mutex, OnceLock};

mod crown;
mod flux;
mod map;
mod safety;
mod sort;
mod tools;
mod torch;

include!("trees.generated.rs");

const STORED: &str = "stored";
const SOIL: &str = "soil";
/// How long a machine waits when the block below has no room, in ticks.
const RETRY: u32 = 40;

/// The machines that wait for room below, by task token. The game drops its tasks with the world.
static WAITING: Mutex<Vec<(u64, LevelRef, [i32; 3])>> = Mutex::new(Vec::new());

/// Runs the machine again after [`RETRY`] ticks. One that already waits is not added twice.
fn retry(host: &mut dyn ServerHost, level: LevelRef, pos: [i32; 3]) {
    let mut waiting = WAITING.lock().unwrap();
    if waiting.iter().any(|(_, l, p)| (*l, *p) == (level, pos)) {
        return;
    }
    let token = waiting.iter().map(|(token, ..)| token + 1).max().unwrap_or(0);
    // With its chunk, so that the task runs in the right dimension.
    let chunk = level.chunk_ref(&*host, [pos[0] >> 4, pos[2] >> 4]);
    if chunk.is_some_and(|chunk| host.schedule_chunk_task(chunk, RETRY, token).is_ok()) {
        waiting.push((token, level, pos));
    }
}

/// How far from the player's feet a crouch reaches: to each side, and up or down.
const REACH: [i32; 2] = [3, 1];
/// One in this many plants in reach grows a step at a crouch. A resource tree has its own number in TREES.
const GROWS: i32 = 3;

/// Bone meal for some of the saplings and crops around the player, and a random tick for some pots.
fn encourage(
    host: &mut dyn ServerHost,
    player: u128,
    saplings: Option<&[BlockKey]>,
    wild_keys: Option<&[BlockKey]>,
) -> Option<()> {
    let player = host.player(player)?;
    if player.is_spectator(&*host)? {
        return None;
    }
    let level = player.level(&*host)?;
    let [x, y, z] = player.entity().block_position(&*host)?;
    let [side, up] = REACH;
    for dy in -up..=up {
        for dx in -side..=side {
            for dz in -side..=side {
                let pos = [x + dx, y + dy, z + dz];
                let Some(state) = level.block_state(&*host, pos) else { continue };
                let block = state.block();
                let pot = state.property(&host.block_states(), STORED).ok().flatten().is_some();
                let plant = !pot
                    && ["minecraft:saplings", "minecraft:crops"]
                        .iter()
                        .any(|tag| host.block_in_tag(block, tag) == Some(true));
                let wild = !pot && !plant && wild_keys.is_some_and(|keys| keys.contains(&block));
                if !(pot || plant || wild) {
                    continue;
                }
                let patience = saplings
                    .and_then(|keys| keys.iter().position(|k| *k == block))
                    .map_or(GROWS, |i| TREES[i].2);
                if level.random(host)?.next_int_bound(patience).ok()? != 0 {
                    continue;
                }
                if pot {
                    level.block_random_tick(host, pos);
                } else if !sprout(host, level, pos) {
                    level.bone_meal(host, pos);
                }
            }
        }
    }
    Some(())
}

#[derive(Default)]
pub struct Mod {
    saplings: OnceLock<Vec<BlockKey>>,
    wild: OnceLock<Vec<BlockKey>>,
}

#[mod_api::horizon_mod]
impl Hooks for Mod {
    fn register(&self, registrar: &mut dyn Registrar, _: &RegistrationContext) {
        let _ = safety::MARKER.set(registrar.particle_key("minecraft:end_rod"));
        let keys = TREES.iter().map(|(sapling, ..)| registrar.block_key(sapling));
        let _ = self.saplings.set(keys.collect());
        let wild_keys = WILD.iter().map(|id| registrar.block_key(id));
        let _ = self.wild.set(wild_keys.collect());
        let soils = SOILS.map(|(soil, _)| registrar.item_key(soil));
        for (pot, drop, chance) in POTS {
            let block = registrar.block_key(pot);
            let drop = registrar.item_key(drop);
            registrar.block_part(block, Pot { drop, chance, soils });
            registrar.block_capability(&ITEMS, &block, move |_, at, _, _| {
                let (level, pos) = (at.level, at.pos);
                Some(Box::new(PotItems { level, pos, drop }) as Box<dyn ResourceHandler<ItemResource>>)
            });
        }
        let sieve = registrar.block_key("sky_trees:sieve");
        registrar.block_part(sieve, Sieve);
        let machines = [
            ("sky_trees:auto_hammer", &HAMMER[..]),
            ("sky_trees:auto_sieve", &SIEVE[..]),
        ];
        let kind = registrar
            .block_entity_type("sky_trees:machine")
            .blocks(&machines.map(|(id, _)| id))
            .build();
        // Also attaches the part to the blocks.
        let _ = registrar.block_entity_part(&kind, Machine);
        let machines = machines.map(|(id, recipes)| (registrar.block_key(id), recipes));
        for (block, _) in machines {
            // Every face puts into the one slot. None takes from it.
            let container = ModContainer {
                slots: 1,
                faces: std::array::from_fn(|_| vec![0]),
                inputs: vec![0],
                ..Default::default()
            };
            registrar.block_container(&block, container);
        }
        let _ = RECIPES.set(machines);
        for (id, function) in ISLANDS {
            let block = registrar.block_key(id);
            registrar.block_part(block, Island { function });
        }
        let gate = registrar.block_key("sky_trees:end_gate");
        let portal = registrar.block_key("minecraft:end_portal");
        registrar.block_part(gate, EndGate { portal });
        let book = registrar.item_key("sky_trees:quest_book");
        registrar.item_part(book, QuestBook);
        let crown = registrar.item_key("sky_trees:sky_crown");
        registrar.item_part(crown, crown::Crown);
        torch::register(registrar);
        tools::register(registrar);
        map::register(registrar);
    }

    /// Every quest is an achievement, so the Quest Map takes the place of that screen.
    /// The pause menu's button still opens the game's own.
    fn screen_opening(&self, _: &dyn ClientHost, event: &mut ScreenOpeningEvent<'_>) -> Option<ScreenOpening> {
        if event.new.id != "advancements" || event.current.id == "paused" {
            return None;
        }
        map::opening();
        Some(ScreenOpening::ModScreen)
    }

    fn screen_render_post(&self, host: &dyn ClientHost, event: &mut ScreenRenderPostEvent<'_>) {
        if map::is_open(host) {
            map::render(host, event.draw, event.screen.mouse);
        }
    }

    fn screen_mouse_button_pressed_pre(&self, host: &dyn ClientHost, event: &mut ScreenMouseButtonPressedPreEvent<'_>) -> Flow {
        if !map::is_open(host) {
            return sort::click(host, event);
        }
        if event.button == 0 {
            map::press();
        }
        Flow::Cancel
    }

    fn screen_mouse_dragged_pre(&self, host: &dyn ClientHost, event: &mut ScreenMouseDraggedPreEvent<'_>) -> Flow {
        if !map::is_open(host) {
            return Flow::Continue;
        }
        map::drag(event.screen.mouse, event.delta);
        Flow::Cancel
    }

    fn screen_mouse_button_released_pre(&self, host: &dyn ClientHost, event: &mut ScreenMouseButtonReleasedPreEvent<'_>) -> Flow {
        if !map::is_open(host) {
            return Flow::Continue;
        }
        if event.button == 0 {
            map::release(host, event.screen.mouse);
        }
        Flow::Cancel
    }

    fn screen_mouse_scrolled_pre(&self, host: &dyn ClientHost, event: &mut ScreenMouseScrolledPreEvent<'_>) -> Flow {
        if !map::is_open(host) {
            return Flow::Continue;
        }
        map::scroll(event.screen.mouse, event.scroll[1] as f32);
        Flow::Cancel
    }

    /// H closes the map, Escape first the window in it, F fits the chapter.
    fn screen_key_pressed_pre(&self, host: &dyn ClientHost, press: &mut ScreenKeyPressedPreEvent<'_>) -> Flow {
        let ScreenKeyPressedPreEvent { key: pressed, .. } = press;
        if map::is_open(host) && *pressed == "key.keyboard.h" {
            map::close();
            return Flow::Cancel;
        }
        if map::is_open(host) && *pressed == "key.keyboard.f" {
            map::fit();
            return Flow::Cancel;
        }
        if map::is_open(host) && *pressed == "key.keyboard.escape" && map::back() {
            return Flow::Cancel;
        }
        Flow::Continue
    }

    fn client_tick_post(&self, host: &mut dyn ClientHost, _: &mut ClientTickPostEvent) {
        map::tick(host);
        sort::tick(host);
        safety::idle(host);
    }

    fn input_key(&self, _: &mut dyn ClientHost, _: &mut mod_api::InputKeyEvent<'_>) {
        safety::active();
    }

    fn mouse_button_post(&self, _: &mut dyn ClientHost, _: &mut mod_api::MouseButtonPostEvent) {
        safety::active();
    }

    fn player_tick_post(&self, host: HostSide, event: &mut mod_api::PlayerTickPostEvent) {
        if let HostSide::Server(host) = host {
            safety::check(host, event.player);
        }
    }

    /// Before the held item acts, so bone meal grows a crop and the next click harvests it.
    fn right_click_block(&self, host: HostSide, event: &mut RightClickBlockEvent<'_>) -> Flow {
        let HostSide::Server(host) = host else { return Flow::Continue };
        if event.click.hand != Hand::Main
            || harvest(host, event.click).or_else(|| tend(host, event.click)).is_none()
         {
            return Flow::Continue;
        }
        *event.cancellation_result = InteractionResult::SuccessServer;
        Flow::Cancel
    }

    fn entity_place(&self, host: &mut dyn ServerHost, event: &mut EntityPlaceEvent) -> Flow {
        flux::place(host, event);
        Flow::Continue
    }

    fn register_commands(&self, _: &mut dyn ServerHost, event: &mut RegisterCommandsEvent<'_>) {
        event.commands.push(Command::new("darkspots"));
        event.commands.push(Command::new("quests"));
        event.commands.push(Command::new("quests <quest:word>"));
    }

    fn run_mod_command(&self, host: &mut dyn ServerHost, event: &mut RunModCommandEvent<'_>) -> Flow {
        if event.command.literals == ["darkspots"] {
            if let CommandSource::Player { player, .. } = event.source {
                safety::scan(host, *player);
            }
            return Flow::Cancel;
        }
        if event.command.literals != ["quests"] {
            return Flow::Continue;
        }
        if let CommandSource::Player { player, .. } = event.source {
            // Without a word it opens the map. With a quest's id, as in the chat's link, it claims the reward.
            let quest = match event.command.argument("quest") {
                Some(CommandArgumentValue::String(quest)) => quest.as_str(),
                _ => "",
            };
            map::act(host, *player, quest);
            let show = map::chooses(quest);
            map::send(host, *player, quest.is_empty() || show.is_some(), show);
        }
        Flow::Cancel
    }

    fn player_logged_in(&self, host: &mut dyn ServerHost, event: &mut PlayerLoggedInEvent<'_>) {
        crown::arrived(host, event.player);
    }

    fn player_respawned(&self, host: &mut dyn ServerHost, event: &mut PlayerRespawnedEvent<'_>) {
        crown::arrived(host, event.player);
    }

    fn server_starting(&self, _: &mut dyn ServerHost, _: &mut ServerStartingEvent) {
        WAITING.lock().unwrap().clear();
        flux::forget();
        TRIED.lock().unwrap().clear();
        torch::forget();
        safety::reset();
    }

    /// No monsters near a Mega Torch.
    fn potential_spawns(&self, _: &dyn Host, event: &mut PotentialSpawnsEvent<'_>) -> Flow {
        if event.category == "monster" && torch::guards(event.dimension, event.pos) {
            event.entries.clear();
        }
        Flow::Continue
    }

    fn scheduled_task(&self, host: &mut dyn ServerHost, event: &mut ScheduledTaskEvent<'_>) {
        if crown::resend(host, event.token) || flux::join(host, event.token) {
            return;
        }
        let due = {
            let mut waiting = WAITING.lock().unwrap();
            let index = waiting.iter().position(|(token, ..)| *token == event.token);
            index.map(|index| waiting.swap_remove(index))
        };
        if let Some((_, level, pos)) = due {
            let _ = process(host, level, pos);
        }
    }

    /// Crouching beside plants makes them grow and ticks Moss auto-repair on held sky tools.
    fn player_toggle_sneak(&self, host: &mut dyn ServerHost, event: &mut PlayerToggleSneakEvent<'_>) {
        if event.sneaking {
            tools::maybe_auto_repair(host, event.player);
            let _ = encourage(
                host,
                event.player,
                self.saplings.get().map(Vec::as_slice),
                self.wild.get().map(Vec::as_slice),
            );
        }
    }

    fn player_break_speed(&self, host: HostSide, event: &mut PlayerBreakSpeedEvent) -> Flow {
        tools::apply_break_speed(host, event);
        Flow::Continue
    }

    fn player_destroyed_block(&self, host: &mut dyn ServerHost, _event: &mut PlayerDestroyedBlockEvent) {
        if let Some(player) = host.players().acting_player() {
            tools::reward_break(host, player);
        }
    }

    fn block_grow_feature(
        &self,
        level: &mut dyn LevelRandomHost,
        event: &mut BlockGrowFeatureEvent<'_>,
    ) -> Flow {
        let at = [event.pos.x, event.pos.y, event.pos.z];
        let block = level.block_state(at).map(|state| state.block());
        let tree = self
            .saplings
            .get()
            .and_then(|keys| keys.iter().position(|key| Some(*key) == block));
        if let Some(i) = tree {
            *event.feature = Some(TREES[i].1.to_owned());
        }
        Flow::Continue
    }
}

struct Sieve;

#[mod_api::horizon_part]
impl BlockPart for Sieve {
    fn use_item_on(
        &self,
        host: &mut dyn ServerHost,
        event: &mut UseItemOnEvent<'_>,
    ) -> Option<InteractionResult> {
        let click = event.click;
        let stack = click.stack?;
        let held = stack.item().id(&*host);
        let (_, table) = SIEVE.iter().find(|(item, _)| *item == held)?;
        let level = host.level(click.dimension.key().id())?;
        let player = host.player(click.player)?;
        let [x, y, z] = click.pos;
        let above = [f64::from(x) + 0.5, f64::from(y) + 1.0, f64::from(z) + 0.5];
        // Roll first: a missing table must not eat the block.
        let drops = level.roll_loot(host, table, above, None, None).ok()??;
        if player.has_infinite_materials(&*host) != Some(true) {
            let hand = host.living(player.entity())?;
            if !hand.set_hand_item(host, click.hand, stack.clone().shrink(1)).ok()? {
                return None;
            }
        }
        for drop in drops {
            let _ = level.pop_resource(host, [x, y + 1, z], drop);
        }
        level.play_sound(host, "minecraft:block.gravel.hit", above, SoundSource::Blocks, 0.6, 1.2);
        Some(InteractionResult::SuccessServer)
    }
}

/// Processes what a hopper or pipe puts in, at the moment it arrives, so it never ticks.
/// Without room below, the input stays inside, and only then a retry is scheduled.
struct Machine;

#[mod_api::horizon_part]
impl BlockPart for Machine {
    fn contents_changed(&self, host: &mut dyn ServerHost, event: &mut ContentsChangedEvent) {
        let pos = [event.pos.x, event.pos.y, event.pos.z];
        let _ = process(host, event.level, pos);
    }
}

/// What waited when the world closed goes on.
#[mod_api::horizon_part]
impl BlockEntityPart for Machine {
    fn block_entity_on_load(&self, host: HostSide, event: &mut BlockEntityOnLoadEvent) {
        if let HostSide::Server(host) = host {
            retry(host, event.level, event.pos);
        }
    }
}

/// Each machine block, with the loot table to roll for each input. Any other item passes through.
static RECIPES: OnceLock<[(BlockKey, &'static [(&'static str, &'static str)]); 2]> = OnceLock::new();

/// Runs a machine: the whole stack first, then one by one for as long as there is room.
fn process(host: &mut dyn ServerHost, level: LevelRef, pos: [i32; 3]) -> Option<()> {
    let block = level.block_state(&*host, pos)?.block();
    let (_, recipes) = RECIPES.get()?.iter().find(|(key, _)| *key == block)?;
    let entity = host.block_entity(level, pos)?;
    let work = Work { level, pos, entity, recipes };
    let input = entity.item_slot(&*host, 0).ok()??;
    if work.pass(host, &input, input.count())? {
        return Some(());
    }
    loop {
        let input = entity.item_slot(&*host, 0).ok()??;
        if !work.pass(host, &input, 1)? {
            break;
        }
    }
    retry(host, level, pos);
    Some(())
}

struct Work {
    level: LevelRef,
    pos: [i32; 3],
    entity: BlockEntityRef,
    recipes: &'static [(&'static str, &'static str)],
}

impl Work {
    /// Processes `amount` of the input. False if the result does not fit: then nothing changed.
    fn pass(
        &self,
        host: &mut dyn ServerHost,
        input: &ItemStack,
        amount: u32,
    ) -> Option<bool> {
        let Self { level, pos, entity, recipes } = *self;
        let held = input.item().id(&*host);
        let mut output = Vec::new();
        // Roll first: a missing table must not eat the input.
        if let Some((_, table)) = recipes.iter().find(|(item, _)| *item == held) {
            let centre = pos.map(|c| f64::from(c) + 0.5);
            for _ in 0..amount {
                output.extend(level.roll_loot(host, table, centre, None, None).ok()??);
            }
        } else {
            output.extend(ItemResource::of(input).to_stack(amount));
        }
        let output = merged(&output);
        let left = ItemResource::of(input).to_stack(input.count() - amount);
        let below = level.capability(host, &ITEMS, [pos[0], pos[1] - 1, pos[2]], Some(Direction::Up));
        let done = host.transaction(|host, tx| {
            if !matches!(entity.set_item_slot(host, tx, 0, left), Ok(true)) {
                return Err(());
            }
            let Some(below) = &below else { return Ok(()) };
            let fits = output.iter().all(|(item, n)| below.insert_any(host, tx, item, *n) == *n);
            if fits { Ok(()) } else { Err(()) }
        });
        if done.is_err() {
            return Some(false);
        }
        if below.is_none() {
            for (item, amount) in output {
                spill(host, level, pos, &item, amount);
            }
        }
        Some(true)
    }
}

/// Drops the items, in stacks of the item's own size.
fn spill(host: &mut dyn ServerHost, level: LevelRef, pos: [i32; 3], item: &ItemResource, amount: u32) {
    let limit = host.max_stack_size(item.item()).unwrap_or(1).max(1);
    let mut rest = amount;
    while rest > 0 {
        let part = rest.min(limit);
        if let Some(stack) = item.to_stack(part) {
            let _ = level.pop_resource(host, pos, stack);
        }
        rest -= part;
    }
}

/// A click with an empty hand turns the block into an island. The datapack's function builds it.
struct Island {
    function: &'static str,
}

#[mod_api::horizon_part]
impl BlockPart for Island {
    fn use_without_item(
        &self,
        host: &mut dyn ServerHost,
        event: &mut UseWithoutItemEvent<'_>,
    ) -> Option<InteractionResult> {
        // A held block is meant to be placed.
        if event.click.stack.is_some() {
            return None;
        }
        let [x, y, z] = event.click.pos;
        let dimension = event.click.dimension.key().id();
        // Out of the build height or beside an unloaded chunk, the block must not be used up.
        let level = host.level(dimension)?;
        let corners = [[-4, -2, -4], [4, -2, -4], [-4, -2, 4], [4, 16, 4]];
        let room = corners.iter().all(|[dx, dy, dz]| level.is_loaded(&*host, [x + dx, y + dy, z + dz]));
        let run = if room {
            format!("function {}", self.function)
        } else {
            r#"title @p actionbar "There is no room for an island here.""#.to_owned()
        };
        let line = format!("execute in {dimension} positioned {x} {y} {z} run {run}");
        host.commands().run_command(&line);
        Some(InteractionResult::SuccessServer)
    }
}

/// Plants that grow in height, up to TALL blocks. Bone meal does nothing to them in the plain game.
const STALKS: [&str; 2] = ["minecraft:sugar_cane", "minecraft:cactus"];
const WART: &str = "minecraft:nether_wart";
const WILD: [&str; 3] = [STALKS[0], STALKS[1], WART];
const TALL: i32 = 3;

/// The stalk at `pos`: its block, the height of its lowest block, and how many there are.
fn stalk(host: &dyn ServerHost, level: LevelRef, [x, y, z]: [i32; 3]) -> Option<(BlockState, i32, i32)> {
    let state = level.block_state(host, [x, y, z])?;
    let block = state.block();
    if !STALKS.iter().any(|id| block.id(host) == *id) {
        return None;
    }
    let same = |y: i32| level.block_state(host, [x, y, z]).is_some_and(|s| s.block() == block);
    let low = (1..16).map(|n| y - n).find(|y| !same(*y))? + 1;
    let high = (1..16).map(|n| y + n).find(|y| !same(*y))? - 1;
    Some((state, low, high - low + 1))
}

/// Grows what bone meal cannot: a stalk by one block, nether wart by one age.
/// Only the lowest block of a stalk answers, so a crouch counts each stalk once.
fn sprout(host: &mut dyn ServerHost, level: LevelRef, pos: [i32; 3]) -> bool {
    let states = host.block_states();
    let Some(state) = level.block_state(&*host, pos) else {
        return false;
    };
    let next = if let Some((_, low, height)) = stalk(&*host, level, pos) {
        let top = [pos[0], low + height, pos[2]];
        let free = level.block_state(&*host, top).is_some_and(|s| s.block().id(&*host) == "minecraft:air");
        if height >= TALL || pos[1] != low || !free {
            return false;
        }
        state.with(&states, "age", "0").ok().map(|young| (top, young))
    } else if state.block().id(&*host) == WART {
        let age = count(state.property(&states, "age").ok().flatten());
        state.with(&states, "age", &(age + 1).to_string()).ok().map(|older| (pos, older))
    } else {
        None
    };
    let Some((at, state)) = next else {
        return false;
    };
    level.set_block(host, at, state, BlockUpdateFlags::NEIGHBORS | BlockUpdateFlags::CLIENTS).unwrap_or(false)
}

/// A click on a stalk or on nether wart: bone meal grows it. A stalk that is tall enough loses all but
/// its lowest block. More of the same plant in the hand still builds.
fn tend(host: &mut dyn ServerHost, click: &BlockClick<'_>) -> Option<()> {
    let level = host.level(click.dimension.key().id())?;
    let player = host.player(click.player)?;
    if player.is_spectator(&*host)? {
        return None;
    }
    let [x, _, z] = click.pos;
    let grown = stalk(&*host, level, click.pos);
    let base = grown.as_ref().map_or(click.pos, |(_, low, _)| [x, *low, z]);
    let holds = |id: &str| click.stack.is_some_and(|s| s.item().id(&*host) == *id);
    let (feeds, builds) = (holds("minecraft:bone_meal"), STALKS.iter().any(|id| holds(id)));
    if feeds && sprout(host, level, base) {
        if player.has_infinite_materials(&*host) != Some(true) {
            let left = click.stack?.clone().shrink(1);
            host.living(player.entity())?.set_hand_item(host, click.hand, left).ok()?;
        }
        let at = click.pos.map(|c| f64::from(c) + 0.5);
        level.play_sound(host, "minecraft:item.bone_meal.use", at, SoundSource::Blocks, 0.8, 1.0);
        return Some(());
    }
    let (_, low, height) = grown?;
    if height < 2 || builds {
        return None;
    }
    let feet = player.entity().block_position(&*host).unwrap_or(click.pos);
    for y in (low + 1..low + height).rev() {
        for stack in level.destroy_block(host, [x, y, z], true, None, true).ok()?.unwrap_or_default() {
            let _ = level.pop_resource(host, feet, stack);
        }
    }
    Some(())
}

/// Crops that a right-click harvests: the block, its ripe age and the seed one replant costs.
const CROPS: [(&str, u32, &str); 8] = [
    ("minecraft:wheat", 7, "minecraft:wheat_seeds"),
    ("minecraft:carrots", 7, "minecraft:carrot"),
    ("minecraft:potatoes", 7, "minecraft:potato"),
    ("minecraft:beetroots", 3, "minecraft:beetroot_seeds"),
    ("minecraft:nether_wart", 3, "minecraft:nether_wart"),
    ("minecraft:cocoa", 2, "minecraft:cocoa_beans"),
    ("farmersdelight:cabbages", 7, "farmersdelight:cabbage_seeds"),
    ("farmersdelight:onions", 7, "farmersdelight:onion"),
];

/// Drops what a ripe crop gives and sets it back to young. The rest of its state stays, such as the
/// side a cocoa pod hangs on.
fn harvest(host: &mut dyn ServerHost, click: &BlockClick<'_>) -> Option<()> {
    let level = host.level(click.dimension.key().id())?;
    let player = host.player(click.player)?;
    if player.is_spectator(&*host)? {
        return None;
    }
    let state = level.block_state(&*host, click.pos)?;
    let id = state.block().id(&*host);
    let (_, ripe, seed) = CROPS.iter().find(|(block, ..)| *block == id)?;
    let states = host.block_states();
    if count(state.property(&states, "age").ok().flatten()) != *ripe {
        return None;
    }
    let young = state.with(&states, "age", "0").ok()?;
    let drops = level.block_drops(host, click.pos, click.stack, Some(player.entity())).ok()??;
    if !level.set_block(host, click.pos, young, BlockUpdateFlags::CLIENTS).ok()? {
        return None;
    }
    // At the player, so nothing falls off the island.
    let feet = player.entity().block_position(&*host).unwrap_or(click.pos);
    let mut paid = false;
    for stack in drops {
        let seeds = !paid && stack.item().id(&*host) == *seed;
        paid |= seeds;
        if let Some(stack) = if seeds { stack.shrink(1) } else { Some(stack) } {
            let _ = level.pop_resource(host, feet, stack);
        }
    }
    let at = click.pos.map(|c| f64::from(c) + 0.5);
    level.play_sound(host, "minecraft:block.crop.break", at, SoundSource::Blocks, 1.0, 1.0);
    Some(())
}

struct QuestBook;

#[mod_api::horizon_part]
impl ItemPart for QuestBook {
    fn use_item(&self, host: HostSide, event: &mut UseItemEvent<'_>) -> Option<InteractionResult> {
        if let HostSide::Server(host) = host {
            let player = host.player(event.player)?;
            map::act(host, player, "");
            map::send(host, player, true, None);
        }
        Some(InteractionResult::Success)
    }
}

/// An ender eye turns the gate into one End portal block. The game's own portal does the rest.
struct EndGate {
    portal: BlockKey,
}

#[mod_api::horizon_part]
impl BlockPart for EndGate {
    fn use_item_on(
        &self,
        host: &mut dyn ServerHost,
        event: &mut UseItemOnEvent<'_>,
    ) -> Option<InteractionResult> {
        let click = event.click;
        let stack = click.stack?;
        if stack.item().id(&*host) != "minecraft:ender_eye" {
            return None;
        }
        let level = host.level(click.dimension.key().id())?;
        let player = host.player(click.player)?;
        let open = BlockState::of(&host.block_states(), self.portal, &[]).ok()?;
        let flags = BlockUpdateFlags::NEIGHBORS | BlockUpdateFlags::CLIENTS;
        if !level.set_block(host, click.pos, open, flags).ok()? {
            return None;
        }
        if player.has_infinite_materials(&*host) != Some(true) {
            let hand = host.living(player.entity())?;
            if !hand.set_hand_item(host, click.hand, stack.clone().shrink(1)).ok()? {
                return None;
            }
        }
        let at = click.pos.map(|c| f64::from(c) + 0.5);
        level.play_sound(host, "minecraft:block.end_portal.spawn", at, SoundSource::Blocks, 0.5, 1.0);
        Some(InteractionResult::SuccessServer)
    }
}

struct Pot {
    drop: ItemKey,
    /// Out of 10000, per random tick.
    chance: i32,
    soils: [ItemKey; SOILS.len()],
}

#[mod_api::horizon_part]
impl BlockPart for Pot {
    fn random_tick(&self, level: &mut dyn LevelWriteHost, event: &mut RandomTickEvent) -> Flow {
        let roll = level
            .random()
            .and_then(|mut random| random.next_int_bound(10_000).ok())
            .unwrap_or(10_000);
        let states = level.block_states();
        let soil = count(event.state.property(&states, SOIL).ok().flatten());
        let stored = count(event.state.property(&states, STORED).ok().flatten());
        // Above 10000 the pot is sure of one drop and rolls for the next.
        let chance = self.chance * soil_speed(soil);
        let grown = u32::try_from(chance / 10_000).unwrap_or(0) + u32::from(roll < chance % 10_000);
        let next = (stored + grown).min(POT_MAX);
        if next != stored {
            if let Ok(state) = event.state.with(&states, STORED, &next.to_string()) {
                let at = [event.pos.x, event.pos.y, event.pos.z];
                level.set_block(at, state, BlockUpdateFlags::CLIENTS);
            }
        }
        Flow::Continue
    }

    /// Better soil goes into the pot, and the old soil comes out.
    fn use_item_on(
        &self,
        host: &mut dyn ServerHost,
        event: &mut UseItemOnEvent<'_>,
    ) -> Option<InteractionResult> {
        let click = event.click;
        let stack = click.stack?;
        let held = stack.item().id(&*host);
        let soil = SOILS.iter().position(|(item, _)| *item == held)? + 1;
        let level = host.level(click.dimension.key().id())?;
        let player = host.player(click.player)?;
        let state = level.block_state(&*host, click.pos)?;
        let states = host.block_states();
        let old = count(state.property(&states, SOIL).ok().flatten()) as usize;
        if soil <= old {
            return Some(InteractionResult::Consume);
        }
        let next = state.with(&states, SOIL, &soil.to_string()).ok()?;
        if !level.set_block(host, click.pos, next, BlockUpdateFlags::CLIENTS).ok()? {
            return None;
        }
        if player.has_infinite_materials(&*host) != Some(true) {
            let hand = host.living(player.entity())?;
            if !hand.set_hand_item(host, click.hand, stack.clone().shrink(1)).ok()? {
                return None;
            }
        }
        if let Some(back) = old.checked_sub(1).and_then(|i| ItemStack::new(self.soils[i], 1)) {
            let [x, y, z] = click.pos;
            let _ = level.pop_resource(host, [x, y + 1, z], back);
        }
        let at = click.pos.map(|c| f64::from(c) + 0.5);
        level.play_sound(host, "minecraft:item.bone_meal.use", at, SoundSource::Blocks, 0.8, 1.0);
        Some(InteractionResult::SuccessServer)
    }

    /// An empty hand takes everything that is ripe.
    fn use_without_item(
        &self,
        host: &mut dyn ServerHost,
        event: &mut UseWithoutItemEvent<'_>,
    ) -> Option<InteractionResult> {
        if event.click.stack.is_some() {
            return None;
        }
        let level = host.level(event.click.dimension.key().id())?;
        let pos = event.click.pos;
        give_back(host, level, pos);
        let stack = ItemStack::new(self.drop, stored(host, level, pos))?;
        if store(host, level, pos, 0) {
            let _ = level.pop_resource(host, [pos[0], pos[1] + 1, pos[2]], stack);
        }
        Some(InteractionResult::SuccessServer)
    }
}

/// What hoppers and pipes see: one slot that only gives. A pipe can try a move and cancel it, and
/// a block write does not roll back. So each move also counts in [`TAKEN`], which does roll back.
/// Where that count is lower than [`TRIED`], a move was cancelled, and [`give_back`] returns it.
struct PotItems {
    level: LevelRef,
    pos: [i32; 3],
    drop: ItemKey,
}

impl ResourceHandler<ItemResource> for PotItems {
    fn size(&self, _: &mut dyn ServerHost) -> usize {
        1
    }
    fn resource(&self, host: &mut dyn ServerHost, _: usize) -> Option<ItemResource> {
        ItemStack::new(self.drop, self.amount(host, 0)).map(|s| ItemResource::of(&s))
    }
    fn amount(&self, host: &mut dyn ServerHost, _: usize) -> u32 {
        give_back(host, self.level, self.pos);
        stored(&*host, self.level, self.pos)
    }
    fn capacity(&self, _: &mut dyn ServerHost, _: usize, _: &ItemResource) -> u32 {
        POT_MAX
    }
    fn is_valid(&self, _: &mut dyn ServerHost, _: usize, _: &ItemResource) -> bool {
        false
    }
    fn insert(
        &self,
        _: &mut dyn ServerHost,
        _: &Transaction,
        _: usize,
        _: &ItemResource,
        _: u32,
    ) -> u32 {
        0
    }
    fn extract(
        &self,
        host: &mut dyn ServerHost,
        _: &Transaction,
        _: usize,
        resource: &ItemResource,
        amount: u32,
    ) -> u32 {
        if resource.item() != self.drop {
            return 0;
        }
        let have = self.amount(host, 0);
        let count = amount.min(have);
        let total = taken(host, self.pos) + count;
        if count == 0 || !take(host, self.pos, total) {
            return 0;
        }
        if !store(host, self.level, self.pos, have - count) {
            take(host, self.pos, total - count);
            return 0;
        }
        let mut tried = TRIED.lock().unwrap();
        tried.retain(|(level, pos, _)| (*level, *pos) != (self.level, self.pos));
        tried.push((self.level, self.pos, total));
        count
    }
}

/// What the moves of the open transaction took from each pot, the cancelled ones included.
static TRIED: Mutex<Vec<(LevelRef, [i32; 3], u32)>> = Mutex::new(Vec::new());

/// What the moves of the open transaction took from the pots of a chunk: x, y, z and how many.
/// A cancelled move takes its part back.
static TAKEN: AttachmentType<Vec<[i32; 4]>> = AttachmentType {
    namespace: "sky_trees",
    name: "taken",
    default: Vec::new,
    codec: Some(AttachmentCodec {
        encode: |taken| {
            let flat = taken.iter().flatten().copied().collect();
            Ok(Compound::from_iter([("pots".into(), Tag::IntArray(flat))]))
        },
        decode: |saved| match saved.get(&"pots".into()) {
            Some(Tag::IntArray(flat)) => Ok(flat.chunks_exact(4).map(|c| [c[0], c[1], c[2], c[3]]).collect()),
            _ => Err(AttachmentError::Decode),
        },
    }),
    copy_on_death: false,
    sync: false,
};

fn chunk_taken(host: &mut dyn ServerHost, [x, _, z]: [i32; 3]) -> (Holder, Vec<[i32; 4]>) {
    let holder = Holder::Chunk([x >> 4, z >> 4]);
    let all = TAKEN.get_existing(host.attachments(), holder).ok().flatten();
    (holder, all.unwrap_or_default())
}

fn taken(host: &mut dyn ServerHost, pos: [i32; 3]) -> u32 {
    let (_, all) = chunk_taken(host, pos);
    all.iter().find(|entry| entry[..3] == pos).map_or(0, |entry| entry[3].unsigned_abs())
}

fn take(host: &mut dyn ServerHost, pos: [i32; 3], total: u32) -> bool {
    let (holder, mut all) = chunk_taken(host, pos);
    all.retain(|entry| entry[..3] != pos);
    if total > 0 {
        all.push([pos[0], pos[1], pos[2], total as i32]);
    }
    if all.is_empty() {
        TAKEN.remove(host.attachments(), holder).is_ok()
    } else {
        TAKEN.set(host.attachments(), holder, all).is_ok()
    }
}

/// Returns what cancelled moves took from the pot. Every access to a pot starts here.
fn give_back(host: &mut dyn ServerHost, level: LevelRef, pos: [i32; 3]) {
    let kept = taken(host, pos);
    let tried = {
        let mut tried = TRIED.lock().unwrap();
        let index = tried.iter().position(|(l, p, _)| (*l, *p) == (level, pos));
        index.map_or(kept, |index| tried.swap_remove(index).2)
    };
    if tried > kept {
        let have = stored(&*host, level, pos);
        store(host, level, pos, (have + tried - kept).min(POT_MAX));
    }
    if kept == 0 {
        return;
    }
    if host.transaction_current().is_none() {
        // Those moves are final.
        take(host, pos, 0);
    } else {
        TRIED.lock().unwrap().push((level, pos, kept));
    }
}

/// Equal items as one amount, so that a full stack makes one move for each kind of item.
fn merged(stacks: &[ItemStack]) -> Vec<(ItemResource, u32)> {
    let mut sums: Vec<(ItemResource, u32)> = Vec::new();
    for stack in stacks {
        let item = ItemResource::of(stack);
        match sums.iter_mut().find(|(known, _)| *known == item) {
            Some((_, amount)) => *amount += stack.count(),
            None => sums.push((item, stack.count())),
        }
    }
    sums
}

fn soil_speed(soil: u32) -> i32 {
    let index = (soil as usize).checked_sub(1);
    index.and_then(|i| SOILS.get(i)).map_or(1, |(_, speed)| *speed)
}

fn count(value: Option<&str>) -> u32 {
    value.and_then(|v| v.parse().ok()).unwrap_or(0)
}

fn stored(host: &dyn ServerHost, level: LevelRef, pos: [i32; 3]) -> u32 {
    let states = host.block_states();
    let state = level.block_state(host, pos);
    count(state.and_then(|s| s.property(&states, STORED).ok().flatten()))
}

fn store(host: &mut dyn ServerHost, level: LevelRef, pos: [i32; 3], amount: u32) -> bool {
    let Some(state) = level.block_state(&*host, pos) else {
        return false;
    };
    let Ok(next) = state.with(&host.block_states(), STORED, &amount.to_string()) else {
        return false;
    };
    level
        .set_block(host, pos, next, BlockUpdateFlags::CLIENTS)
        .unwrap_or(false)
}
