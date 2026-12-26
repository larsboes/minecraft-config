//! Sky Trees: resource trees, pots that grow them in one block, sieving and hammering, and islands.
//! Nothing here runs on every tick. Saplings and pots use vanilla's random ticks, blocks act on a
//! click, machines act when an item arrives, and a pot is read only when a hopper or pipe asks.
use mod_api::{
    BlockGrowFeatureEvent, BlockKey, BlockPart, BlockState, BlockUpdateFlags, ContentsChangedEvent,
    Direction, Flow, Hooks, HostBlockStates, HostTransaction, ITEMS, InteractionResult, ItemKey,
    ItemResource, ItemStack, LevelRandomHost, LevelRef, LevelWriteHost, ModContainer, RandomSource,
    RandomTickEvent, Registrar, RegistrationContext, ResourceHandler, ServerHost, SoundSource,
    Transaction, UseItemOnEvent, UseWithoutItemEvent,
};
use std::sync::OnceLock;

include!("trees.generated.rs");

const STORED: &str = "stored";
const SOIL: &str = "soil";

#[derive(Default)]
pub struct Mod {
    saplings: OnceLock<Vec<BlockKey>>,
}

#[mod_api::horizon_mod]
impl Hooks for Mod {
    fn register(&self, registrar: &mut dyn Registrar, _: &RegistrationContext) {
        let keys = TREES.iter().map(|(sapling, _)| registrar.block_key(sapling));
        let _ = self.saplings.set(keys.collect());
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
        registrar
            .block_entity_type("sky_trees:machine")
            .blocks(&machines.map(|(id, _)| id))
            .build();
        for (id, recipes) in machines {
            let block = registrar.block_key(id);
            // Every face puts into the one slot. None takes from it.
            let container = ModContainer {
                slots: 1,
                faces: std::array::from_fn(|_| vec![0]),
                inputs: vec![0],
                ..Default::default()
            };
            registrar.block_container(&block, container);
            registrar.block_part(block, Machine { recipes });
        }
        for (id, function) in ISLANDS {
            let block = registrar.block_key(id);
            registrar.block_part(block, Island { function });
        }
        let gate = registrar.block_key("sky_trees:end_gate");
        let portal = registrar.block_key("minecraft:end_portal");
        registrar.block_part(gate, EndGate { portal });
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
            hand.set_hand_item(host, click.hand, stack.clone().shrink(1)).ok()?;
        }
        for drop in drops {
            let _ = level.pop_resource(host, [x, y + 1, z], drop);
        }
        level.play_sound(host, "minecraft:block.gravel.hit", above, SoundSource::Blocks, 0.6, 1.2);
        Some(InteractionResult::SuccessServer)
    }
}

/// Processes what a hopper or pipe puts in, at the moment it arrives, so it never ticks.
/// `recipes` names the loot table to roll for each input. Any other item passes through.
struct Machine {
    recipes: &'static [(&'static str, &'static str)],
}

#[mod_api::horizon_part]
impl BlockPart for Machine {
    fn contents_changed(&self, host: &mut dyn ServerHost, event: &mut ContentsChangedEvent) {
        let pos = [event.pos.x, event.pos.y, event.pos.z];
        let _ = self.process(host, event.level, pos);
    }
}

impl Machine {
    fn process(&self, host: &mut dyn ServerHost, level: LevelRef, pos: [i32; 3]) -> Option<()> {
        let entity = host.block_entity(level, pos)?;
        let input = entity.item_slot(&*host, 0).ok()??;
        let held = input.item().id(&*host);
        let centre = pos.map(|c| f64::from(c) + 0.5);
        // Roll first: a missing table must not eat the input.
        let output = match self.recipes.iter().find(|(item, _)| *item == held) {
            Some((_, table)) => {
                let mut rolled = Vec::new();
                for _ in 0..input.count() {
                    rolled.extend(level.roll_loot(host, table, centre, None, None).ok()??);
                }
                rolled
            }
            None => vec![input],
        };
        let emptied = host.transaction(|host, tx| entity.set_item_slot(host, tx, 0, None));
        if !matches!(emptied, Ok(true)) {
            return None;
        }
        let [x, y, z] = pos;
        let below = level.capability(host, &ITEMS, [x, y - 1, z], Some(Direction::Up));
        for (item, amount) in merged(&output) {
            let moved = below.as_ref().map_or(0, |below| {
                host.transaction(|host, tx| Ok::<u32, ()>(below.insert_any(host, tx, &item, amount)))
                    .unwrap_or(0)
            });
            // Nothing below, or no room there: drop the rest, in stacks of the item's own size.
            let mut rest = amount.saturating_sub(moved);
            let limit = host.max_stack_size(item.item()).unwrap_or(1).max(1);
            while rest > 0 {
                let part = rest.min(limit);
                if let Some(stack) = item.to_stack(part) {
                    let _ = level.pop_resource(host, pos, stack);
                }
                rest -= part;
            }
        }
        Some(())
    }
}

/// A right-click turns the block into an island. The datapack's function builds it.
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
        let [x, y, z] = event.click.pos;
        let dimension = event.click.dimension.key().id();
        let line = format!(
            "execute in {dimension} positioned {x} {y} {z} run function {}",
            self.function
        );
        host.commands().run_command(&line);
        Some(InteractionResult::SuccessServer)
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
            hand.set_hand_item(host, click.hand, stack.clone().shrink(1)).ok()?;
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
            hand.set_hand_item(host, click.hand, stack.clone().shrink(1)).ok()?;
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
        let level = host.level(event.click.dimension.key().id())?;
        let pos = event.click.pos;
        let stack = ItemStack::new(self.drop, stored(host, level, pos))?;
        if store(host, level, pos, 0) {
            let _ = level.pop_resource(host, [pos[0], pos[1] + 1, pos[2]], stack);
        }
        Some(InteractionResult::SuccessServer)
    }
}

/// What hoppers and pipes see: one slot that only gives.
/// A block write does not roll back, so a refused move can waste a drop. It never copies one.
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
        ItemStack::new(self.drop, stored(host, self.level, self.pos)).map(|s| ItemResource::of(&s))
    }
    fn amount(&self, host: &mut dyn ServerHost, _: usize) -> u32 {
        stored(host, self.level, self.pos)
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
        let have = stored(host, self.level, self.pos);
        let taken = amount.min(have);
        if taken > 0 && !store(host, self.level, self.pos, have - taken) {
            return 0;
        }
        taken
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
