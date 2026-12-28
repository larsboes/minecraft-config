//! The Tree Pot: soil, a sapling and, if wanted, a hopper go in, by click or on its screen. A random tick decides how
//! much grew. The drops go into the pot's slots at the next server tick, and with a hopper straight on into the
//! container below. The slots are what counts. The block state only shows them.
use super::*;
use mod_api::{ClientHost, Host, MenuContainer, MenuPart, MenuSlotRulesEvent, Screen, ScreenDrawEvent, ScreenEvent, ScreenExtras, ScreenTooltipEvent, SetPlacedByEvent, Text, UseItemOnBlockEvent, UsePhase};

const POT: &str = "sky_trees:tree_pot";
/// The slots before those for what grew.
const SOIL: usize = 0;
const SAPLING: usize = 1;
const HOPPER: usize = 2;
const SLOTS: usize = POT_IN + POT_OUT;

type Counts = [u32; POT_SLOTS];

struct Keys {
    pot: BlockKey,
    /// Older worlds have one block for each tree. Such a pot becomes a Tree Pot as soon as something happens to it.
    old: Vec<BlockKey>,
    air: BlockKey,
    /// Dirt, then the better ones in the order of SOILS.
    soils: Vec<ItemKey>,
    saplings: Vec<ItemKey>,
    hopper: ItemKey,
    grows: Vec<[ItemKey; POT_SLOTS]>,
}
static KEYS: OnceLock<Keys> = OnceLock::new();

/// What a random tick made: the pot, the tree and how many of each item. A random tick cannot reach a slot.
struct Grown {
    dimension: LevelDimension,
    pos: [i32; 3],
    tree: usize,
    counts: Counts,
}
static GROWN: Mutex<Vec<Grown>> = Mutex::new(Vec::new());

pub fn register(registrar: &mut dyn Registrar) {
    let old_ids = POTS.map(|(_, old, _)| old);
    let keys = Keys {
        pot: registrar.block_key(POT),
        old: old_ids.iter().map(|id| registrar.block_key(id)).collect(),
        air: registrar.block_key("minecraft:air"),
        soils: std::iter::once("minecraft:dirt").chain(SOILS.iter().map(|(soil, _)| *soil)).map(|id| registrar.item_key(id)).collect(),
        saplings: TREES.iter().map(|(sapling, ..)| registrar.item_key(sapling)).collect(),
        hopper: registrar.item_key("minecraft:hopper"),
        grows: POTS.iter().map(|(.., grows)| grows.map(|(item, _)| registrar.item_key(item))).collect(),
    };
    let kind = registrar.block_entity_type(POT).blocks(&[POT]).build();
    let _ = registrar.block_entity_part(&kind, Contents);
    registrar.block_part(keys.pot, Pot);
    // Every face gives what grew. None puts anything in.
    let grown: Vec<usize> = (POT_IN..SLOTS).collect();
    let container = ModContainer {
        slots: SLOTS,
        faces: std::array::from_fn(|_| grown.clone()),
        outputs: grown,
        menu: Some(POT.into()),
        ..Default::default()
    };
    registrar.block_container(&keys.pot, container);
    registrar.menu_part(POT, Slots);
    let icons = [(SOIL, "soil"), (SAPLING, "sapling"), (HOPPER, "hopper")];
    let icons = icons.iter().fold(ScreenExtras::new(), |all, (slot, name)| all.slot_icon(*slot, format!("sky_trees:container/slot/pot_{name}")));
    registrar.menu_screen_extras(POT, icons);

    let _ = registrar.block_entity_type("sky_trees:pot").blocks(&old_ids).build();
    for (tree, block) in keys.old.iter().enumerate() {
        registrar.block_part(*block, OldPot(tree));
        let container = ModContainer {
            slots: POT_SLOTS,
            faces: std::array::from_fn(|_| (0..POT_SLOTS).collect()),
            outputs: (0..POT_SLOTS).collect(),
            ..Default::default()
        };
        registrar.block_container(block, container);
    }
    let _ = KEYS.set(keys);
}

pub fn is_pot(block: BlockKey) -> bool {
    KEYS.get().is_some_and(|keys| keys.pot == block || keys.old.contains(&block))
}

pub fn forget() {
    GROWN.lock().unwrap().clear();
}

/// The server answers every click on a pot. The client has to know, or it shows the held block placed for a moment.
pub fn predict(host: &dyn ClientHost, event: &mut UseItemOnBlockEvent<'_>) -> Flow {
    let ours = event.phase == UsePhase::Block
        && event.click.hand == Hand::Main
        && host.level(host.dimension()).and_then(|level| level.block(host, event.click.pos)).is_some_and(is_pot);
    if !ours {
        return Flow::Continue;
    }
    *event.cancellation_result = InteractionResult::Success;
    Flow::Cancel
}

/// Puts what grew into the pots.
pub fn harvest(host: &mut dyn ServerHost) {
    let grown = std::mem::take(&mut *GROWN.lock().unwrap());
    for Grown { dimension, pos, tree, counts } in grown {
        if let Some(level) = host.level(dimension.key().id())
            && let Some(pot) = Held::at(host, level, pos)
        {
            pot.ripen(host, tree, counts);
        }
    }
}

/// A pot at one place, with its slots.
struct Held {
    level: LevelRef,
    pos: [i32; 3],
    entity: BlockEntityRef,
}

impl Held {
    fn at(host: &mut dyn ServerHost, level: LevelRef, pos: [i32; 3]) -> Option<Self> {
        let keys = KEYS.get()?;
        let state = level.block_state(&*host, pos)?;
        if state.block() == keys.pot {
            return Some(Self { level, pos, entity: host.block_entity(level, pos)? });
        }
        let tree = keys.old.iter().position(|old| *old == state.block())?;
        Self::renew(host, level, pos, state, tree)
    }

    /// Turns a pot of an older world into a Tree Pot, with everything that was in it.
    fn renew(host: &mut dyn ServerHost, level: LevelRef, pos: [i32; 3], state: BlockState, tree: usize) -> Option<Self> {
        let keys = KEYS.get()?;
        let one = |item: Option<&ItemKey>| item.and_then(|item| ItemStack::new(*item, 1));
        let mut slots: Vec<Option<ItemStack>> = vec![None; SLOTS];
        slots[SOIL] = one(keys.soils.get(property(host, state, "soil") as usize));
        slots[SAPLING] = one(keys.saplings.get(tree));
        let hopper = state.property(&host.block_states(), "hopper").ok().flatten() == Some("yes");
        slots[HOPPER] = one(hopper.then_some(&keys.hopper));
        let old = host.block_entity(level, pos).map(|entity| Self { level, pos, entity });
        for slot in 0..POT_SLOTS {
            slots[POT_IN + slot] = old.as_ref().and_then(|pot| pot.slot(&*host, slot));
        }
        // The oldest pots had no slots. They kept the number of drops in the state. A 1 can also be a slot that is empty now.
        let stored = property(host, state, "stored");
        if (old.is_none() || stored > 1) && slots[POT_IN..].iter().all(Option::is_none) {
            slots[POT_IN] = ItemStack::new(keys.grows[tree][0], stored);
        }
        let air = BlockState::of(&host.block_states(), keys.air, &[]).ok()?;
        let next = BlockState::of(&host.block_states(), keys.pot, &[]).ok()?;
        // Emptied first, or the game would throw out what is in it.
        if let Some(old) = &old
            && !old.put(host, (0..POT_SLOTS).map(|slot| (slot, None)).collect())
        {
            return None;
        }
        level.set_block(host, pos, air, BlockUpdateFlags::CLIENTS).ok()?;
        level.set_block(host, pos, next, BlockUpdateFlags::CLIENTS).ok()?;
        let pot = Self { level, pos, entity: host.block_entity(level, pos)? };
        pot.put(host, slots.into_iter().enumerate().collect());
        pot.show(host);
        Some(pot)
    }

    fn slot(&self, host: &dyn ServerHost, slot: usize) -> Option<ItemStack> {
        self.entity.item_slot(host, slot as u32).ok().flatten()
    }

    fn count(&self, host: &dyn ServerHost, slot: usize) -> u32 {
        self.slot(host, slot).map_or(0, |stack| stack.count())
    }

    fn index(&self, host: &dyn ServerHost, slot: usize, items: &[ItemKey]) -> Option<usize> {
        let held = self.slot(host, slot)?.item();
        items.iter().position(|item| *item == held)
    }

    /// Writes all of these slots or none. The game answers false for a slot that stays the same, so those are left out.
    fn put(&self, host: &mut dyn ServerHost, slots: Vec<(usize, Option<ItemStack>)>) -> bool {
        let same = |a: &Option<ItemStack>, b: &Option<ItemStack>| {
            let what = |s: &Option<ItemStack>| s.as_ref().map(|s| (s.item(), s.count()));
            what(a) == what(b)
        };
        let changes: Vec<_> = slots.into_iter().filter(|(slot, stack)| !same(&self.slot(&*host, *slot), stack)).collect();
        let done = host.transaction(|host, tx| {
            for (slot, stack) in changes {
                if !matches!(self.entity.set_item_slot(host, tx, slot as u32, stack), Ok(true)) {
                    return Err(());
                }
            }
            Ok(())
        });
        let _ = self.entity.set_changed(host);
        done.is_ok()
    }

    /// Adds what grew. Each item has one slot, so none can crowd out the others.
    fn ripen(&self, host: &mut dyn ServerHost, tree: usize, counts: Counts) {
        let Some(grows) = KEYS.get().and_then(|keys| keys.grows.get(tree)) else { return };
        let mut slots: Vec<Option<ItemStack>> = (POT_IN..SLOTS).map(|slot| self.slot(&*host, slot)).collect();
        for (item, grown) in grows.iter().zip(counts).filter(|(_, grown)| *grown > 0) {
            let own = slots.iter().position(|held| held.as_ref().is_some_and(|held| held.item() == *item));
            let Some(slot) = own.or_else(|| slots.iter().position(Option::is_none)) else { continue };
            let have = slots[slot].as_ref().map_or(0, |held| held.count());
            let limit = host.max_stack_size(*item).unwrap_or(POT_MAX).min(POT_MAX).max(have);
            slots[slot] = ItemStack::new(*item, (have + grown).min(limit));
        }
        self.put(host, slots.into_iter().enumerate().map(|(n, stack)| (POT_IN + n, stack)).collect());
        self.settle(host);
    }

    /// Pours if there is a hopper, and then shows what is in the pot.
    fn settle(&self, host: &mut dyn ServerHost) {
        if self.slot(&*host, HOPPER).is_some() {
            self.pour(host);
        }
        self.show(host);
    }

    /// Moves what fits into the container below. The rest stays for the next time.
    fn pour(&self, host: &mut dyn ServerHost) {
        let [x, y, z] = self.pos;
        let Some(below) = self.level.capability(host, &ITEMS, [x, y - 1, z], Some(Direction::Up)) else {
            return;
        };
        // One transaction per item, so one without room does not hold up the others.
        for slot in POT_IN..SLOTS {
            let Some(stack) = self.slot(&*host, slot) else { continue };
            let _ = host.transaction(|host, tx| {
                let moved = below.insert_any(host, tx, &ItemResource::of(&stack), stack.count());
                let left = ItemStack::new(stack.item(), stack.count().saturating_sub(moved));
                match self.entity.set_item_slot(host, tx, slot as u32, left) {
                    Ok(true) if moved > 0 => Ok(moved),
                    _ => Err(()),
                }
            });
        }
        let _ = self.entity.set_changed(host);
    }

    /// The block state follows the slots.
    fn show(&self, host: &mut dyn ServerHost) {
        let Some(keys) = KEYS.get() else { return };
        let Some(state) = self.level.block_state(&*host, self.pos).filter(|state| state.block() == keys.pot) else { return };
        let soil = self.index(&*host, SOIL, &keys.soils).map_or(0, |soil| soil + 1).to_string();
        let tree = self.index(&*host, SAPLING, &keys.saplings).map_or("none", |tree| POTS[tree].0);
        let hopper = if self.slot(&*host, HOPPER).is_some() { "yes" } else { "no" };
        let stored = if (POT_IN..SLOTS).any(|slot| self.count(&*host, slot) > 0) { "1" } else { "0" };
        let states = host.block_states();
        let next = [("soil", soil.as_str()), ("tree", tree), ("hopper", hopper), ("stored", stored)]
            .into_iter()
            .try_fold(state, |state, (name, value)| state.with(&states, name, value).ok());
        if let Some(next) = next.filter(|next| *next != state) {
            let _ = self.level.set_block(host, self.pos, next, BlockUpdateFlags::CLIENTS);
        }
    }

    /// Soil, a sapling or a hopper from the hand goes in, and what it replaces comes back. A click never puts in
    /// worse soil. The screen does.
    fn fit(&self, host: &mut dyn ServerHost, click: &BlockClick<'_>) -> Option<InteractionResult> {
        let keys = KEYS.get()?;
        let stack = click.stack?;
        let player = host.player(click.player)?;
        let place = |items: &[ItemKey]| items.iter().position(|item| *item == stack.item());
        let slot = if let Some(soil) = place(&keys.soils) {
            self.index(&*host, SOIL, &keys.soils).is_none_or(|old| old < soil).then_some(SOIL)?
        } else if let Some(tree) = place(&keys.saplings) {
            (self.index(&*host, SAPLING, &keys.saplings) != Some(tree)).then_some(SAPLING)?
        } else if stack.item() == keys.hopper {
            self.slot(&*host, HOPPER).is_none().then_some(HOPPER)?
        } else {
            return None;
        };
        let back = self.slot(&*host, slot);
        if !self.put(host, vec![(slot, ItemStack::new(stack.item(), 1))]) {
            return None;
        }
        if player.has_infinite_materials(&*host) != Some(true) {
            let hand = host.living(player.entity())?;
            if !matches!(hand.set_hand_item(host, click.hand, stack.clone().shrink(1)), Ok(true)) {
                self.put(host, vec![(slot, back)]);
                return None;
            }
        }
        if let Some(back) = back {
            let feet = player.entity().block_position(&*host).unwrap_or(click.pos);
            let _ = self.level.pop_resource(host, feet, back);
        }
        let sound = ["minecraft:item.bone_meal.use", "minecraft:block.grass.place", "minecraft:block.metal.place"][slot];
        let at = click.pos.map(|c| f64::from(c) + 0.5);
        self.level.play_sound(host, sound, at, SoundSource::Blocks, 0.8, 1.0);
        self.settle(host);
        if let Some(soil) = self.index(&*host, SOIL, &keys.soils).map(|soil| soil + 1) {
            let line = match self.index(&*host, SAPLING, &keys.saplings) {
                Some(tree) => format!("Grows {} times as fast as in dirt, about {} an hour", speed(soil), hourly(tree, soil)),
                None => format!("Grows {} times as fast as in dirt. Now add a sapling", speed(soil)),
            };
            let _ = player.action_bar(host, Text::literal(&line));
        }
        Some(InteractionResult::SuccessServer)
    }

    /// Everything that is ripe, at the player, so nothing falls off the island.
    fn take(&self, host: &mut dyn ServerHost, click: &BlockClick<'_>) -> Option<InteractionResult> {
        let player = host.player(click.player)?;
        let ripe: Vec<ItemStack> = (POT_IN..SLOTS).filter_map(|slot| self.slot(&*host, slot)).collect();
        if ripe.is_empty() || !self.put(host, (POT_IN..SLOTS).map(|slot| (slot, None)).collect()) {
            return None;
        }
        self.show(host);
        let feet = player.entity().block_position(&*host).unwrap_or(click.pos);
        for stack in ripe {
            let _ = self.level.pop_resource(host, feet, stack);
        }
        Some(InteractionResult::SuccessServer)
    }
}

fn property(host: &dyn ServerHost, state: BlockState, name: &str) -> u32 {
    count(state.property(&host.block_states(), name).ok().flatten())
}

/// How many times as fast as in dirt a tree grows. `soil` is 1 for dirt.
fn speed(soil: usize) -> i32 {
    soil.checked_sub(2).and_then(|n| SOILS.get(n)).map_or(1, |(_, speed)| *speed)
}

/// How many of its main item a tree gives in an hour, on average.
fn hourly(tree: usize, soil: usize) -> i32 {
    let (_, yields) = POTS[tree].2[0];
    (i64::from(yields) * i64::from(speed(soil)) * i64::from(HOUR) / 1_000_000) as i32
}

/// What a random tick adds for a tree. `soil` is 1 for dirt.
fn roll(level: &mut dyn LevelWriteHost, tree: usize, soil: usize) -> Counts {
    let speed = speed(soil);
    POTS[tree].2.map(|(_, yields)| {
        // Not `random()`: that is a copy, so every item would get the same roll.
        let roll = level.with_random(|random| random.next_int_bound(10_000).ok()).flatten().unwrap_or(10_000);
        let yields = yields * speed;
        // The whole part is sure, the rest is a chance for one more.
        u32::try_from(yields / 10_000).unwrap_or(0) + u32::from(roll < yields % 10_000)
    })
}

fn grow(level: &mut dyn LevelWriteHost, event: &RandomTickEvent, tree: usize, soil: usize) {
    let counts = roll(level, tree, soil);
    let pos = [event.pos.x, event.pos.y, event.pos.z];
    GROWN.lock().unwrap().push(Grown { dimension: event.dimension, pos, tree, counts });
}

fn click_item(host: &mut dyn ServerHost, click: &BlockClick<'_>) -> Option<InteractionResult> {
    let level = host.level(click.dimension.key().id())?;
    Held::at(host, level, click.pos)?.fit(host, click)
}

/// Takes what is ripe. A pot with nothing to take opens its screen.
fn click_empty(host: &mut dyn ServerHost, click: &BlockClick<'_>) -> Option<InteractionResult> {
    let level = host.level(click.dimension.key().id())?;
    let pot = Held::at(host, level, click.pos)?;
    pot.take(host, click).or_else(|| {
        let _ = host.player(click.player)?.open_menu(host, pot.entity);
        Some(InteractionResult::SuccessServer)
    })
}

struct Pot;

#[mod_api::horizon_part]
impl BlockPart for Pot {
    fn random_tick(&self, level: &mut dyn LevelWriteHost, event: &mut RandomTickEvent) -> Flow {
        let states = level.block_states();
        let soil = count(event.state.property(&states, "soil").ok().flatten()) as usize;
        let tree = event.state.property(&states, "tree").ok().flatten();
        let tree = tree.and_then(|id| POTS.iter().position(|(tree, ..)| *tree == id));
        if let Some(tree) = tree.filter(|_| soil > 0) {
            grow(level, event, tree, soil);
        }
        Flow::Continue
    }

    fn use_item_on(&self, host: &mut dyn ServerHost, event: &mut UseItemOnEvent<'_>) -> Option<InteractionResult> {
        click_item(host, event.click)
    }

    fn use_without_item(&self, host: &mut dyn ServerHost, event: &mut UseWithoutItemEvent<'_>) -> Option<InteractionResult> {
        click_empty(host, event.click)
    }
}

/// The pot of an older world, by its tree.
struct OldPot(usize);

#[mod_api::horizon_part]
impl BlockPart for OldPot {
    fn random_tick(&self, level: &mut dyn LevelWriteHost, event: &mut RandomTickEvent) -> Flow {
        let soil = count(event.state.property(&level.block_states(), "soil").ok().flatten()) as usize;
        grow(level, event, self.0, soil + 1);
        Flow::Continue
    }

    fn set_placed_by(&self, host: &mut dyn ServerHost, event: &mut SetPlacedByEvent<'_>) {
        let _ = Held::at(host, event.level, event.pos);
    }

    fn use_item_on(&self, host: &mut dyn ServerHost, event: &mut UseItemOnEvent<'_>) -> Option<InteractionResult> {
        click_item(host, event.click)
    }

    fn use_without_item(&self, host: &mut dyn ServerHost, event: &mut UseWithoutItemEvent<'_>) -> Option<InteractionResult> {
        click_empty(host, event.click)
    }
}

/// Which items the first slots take, one each.
struct Slots;

#[mod_api::horizon_part]
impl MenuPart for Slots {
    fn menu_slot_rules(&self, _: &dyn Host, event: &mut MenuSlotRulesEvent<'_>) {
        let Some(keys) = KEYS.get().filter(|_| event.container == MenuContainer::Main) else { return };
        let item = event.stack.item();
        event.may_place = match event.slot {
            SOIL => keys.soils.contains(&item),
            SAPLING => keys.saplings.contains(&item),
            HOPPER => item == keys.hopper,
            _ => false,
        };
        if event.slot < POT_IN {
            event.max_stack = 1;
        }
    }
}

/// Where the slots are on the screen, by slot.
const INPUTS: [[f32; 2]; POT_IN] = [[8., 27.], [26., 27.], [44., 27.]];
const ROW: usize = POT_OUT / 2;
const GREY: u32 = 0xff8b8b8b;

fn places() -> Vec<Option<[f32; 2]>> {
    let grown = (0..POT_OUT).map(|n| [80. + (n % ROW) as f32 * 18., 18. + (n / ROW) as f32 * 18.]);
    INPUTS.into_iter().chain(grown).map(Some).collect()
}

/// The tree and the soil in the pot on the screen.
fn shown(host: &dyn ClientHost) -> Option<(usize, usize)> {
    let (keys, menu) = (KEYS.get()?, host.screen_menu()?);
    let place = |slot: usize, items: &[ItemKey]| {
        let item = menu.slot(host, slot)??.item();
        items.iter().position(|known| *known == item)
    };
    Some((place(SAPLING, &keys.saplings)?, place(SOIL, &keys.soils)? + 1))
}

/// The pot's slots. The game drops what is in them when the pot breaks.
struct Contents;

#[mod_api::horizon_part]
impl BlockPart for Contents {
    /// A player, a hopper or a pipe moved something.
    fn contents_changed(&self, host: &mut dyn ServerHost, event: &mut ContentsChangedEvent) {
        let pos = [event.pos.x, event.pos.y, event.pos.z];
        if let Some(pot) = Held::at(host, event.level, pos) {
            pot.show(host);
        }
    }
}

#[mod_api::horizon_part]
impl BlockEntityPart for Contents {
    fn screen(&self, _: &dyn Host, _: &mut ScreenEvent<'_>) -> Option<Screen> {
        Some(Screen { width: 176., height: 150., slots: places(), inventory_y: 68., inventory_x: 8., ..Default::default() })
    }

    fn screen_draw(&self, host: &dyn ClientHost, event: &mut ScreenDrawEvent<'_>) {
        // An arrow from what goes in to what grows.
        let [x, y] = event.origin;
        event.draw.fill([x + 64., y + 34., 7., 2.], GREY);
        for n in 0..4 {
            let n = n as f32;
            event.draw.fill([x + 71. + n, y + 31. + n, 1., 8. - 2. * n], GREY);
        }
        if let Some((tree, soil)) = shown(host) {
            event.draw.text(&format!("{}x: {}/h", speed(soil), hourly(tree, soil)), [x + 8., y + 47.], 0xff404040, false);
        }
    }

    fn screen_tooltip(&self, _: &dyn ClientHost, event: &mut ScreenTooltipEvent<'_>) {
        let [x, y] = event.at;
        let over = INPUTS.iter().position(|[left, top]| (left - 1.0..left + 17.).contains(&x) && (top - 1.0..top + 17.).contains(&y));
        let line = match over {
            Some(SOIL) => "Rich Pot Soil: 2 times as fast as dirt. Living Pot Soil: 4 times",
            Some(SAPLING) => "The sapling of the tree to grow",
            Some(HOPPER) => "Optional: a hopper fills the container below",
            _ => return,
        };
        event.lines.push(line.into());
    }
}
