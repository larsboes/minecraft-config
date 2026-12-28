//! The Tree Pot: soil, a sapling and, if wanted, a hopper go in, by click or on its screen. A random tick decides how
//! much grew. The drops go into the pot's slots at the next server tick, and with a hopper straight on into the
//! container below. The slots are what counts. The block state only shows them.
//!
//! A pot has a record too: its rank, its harvests and what is left of its fertilizer. The rank says how many trees fit.
//! The record is saved with the pot, and the item takes it along when the pot breaks.
use super::*;
use mod_api::{BlockEntityCollectComponentsEvent, CanPlaceItemEvent, ClientHost, Compound, Host, Identifier, PlayerRef, Tag, MenuButtonEvent, ScreenClickEvent, MenuContainer, MenuPart, MenuSlotRulesEvent, Screen, ScreenDrawEvent, ScreenEvent, ScreenExtras, ScreenTooltipEvent, SetPlacedByEvent, Text, UseItemOnBlockEvent, UsePhase};

const POT: &str = "sky_trees:tree_pot";
/// The slots before those for what grew.
const SOIL: usize = 0;
const SAPLING: usize = 1;
const HOPPER: usize = 2;
/// Where what grew ends. The other saplings and the fertilizer came later, so they are behind it.
const GROWN_END: usize = POT_IN + POT_OUT;
const FOOD: usize = GROWN_END + POT_RANKS.len();
const SLOTS: usize = FOOD + 1;
/// The slots of the trees. A pot of rank n uses the first n + 1.
const SAPLINGS: [usize; TREES_MAX] = [SAPLING, GROWN_END, GROWN_END + 1, GROWN_END + 2];
const TREES_MAX: usize = POT_RANKS.len() + 1;
/// Where the pot and its item keep the record.
const RECORD: &str = "sky_pot";
/// The button that makes the next rank.
const BETTER: i32 = 1;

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
    foods: Vec<ItemKey>,
    /// What each rank costs.
    costs: Vec<ItemKey>,
    grows: Vec<[ItemKey; POT_SLOTS]>,
}
static KEYS: OnceLock<Keys> = OnceLock::new();

/// A random tick of a pot, with its dice. It cannot reach a slot, so the next server tick does the rest.
struct Grown {
    dimension: LevelDimension,
    pos: [i32; 3],
    dice: [Counts; TREES_MAX],
}
static GROWN: Mutex<Vec<Grown>> = Mutex::new(Vec::new());
/// Who pressed the button of which pot. The pot is out of the world during the press.
static PRESSED: Mutex<Vec<(u128, [i32; 3])>> = Mutex::new(Vec::new());

/// What a pot has become.
#[derive(Clone, Copy, Default, PartialEq)]
struct Record {
    rank: i32,
    harvests: i32,
    /// For how many harvests the fertilizer lasts.
    fed: i32,
}

impl Record {
    fn read(data: Option<&Compound>) -> Self {
        let Some(Tag::Compound(data)) = data.and_then(|data| data.get(&RECORD.into())) else { return Self::default() };
        let number = |name: &str| match data.get(&name.into()) {
            Some(Tag::Int(n)) => (*n).max(0),
            _ => 0,
        };
        Self { rank: number("rank").min(POT_RANKS.len() as i32), harvests: number("harvests").min(points(POT_LEVELS)), fed: number("fed") }
    }

    fn of_item(stack: &ItemStack) -> Self {
        let components = stack.components();
        match components.as_ref().and_then(|c| c.as_nbt().get(&"minecraft:custom_data".into())) {
            Some(Tag::Compound(data)) => Self::read(Some(data)),
            _ => Self::default(),
        }
    }

    fn nbt(self) -> Compound {
        let mut data = Compound::new();
        let own = [("rank", Tag::Int(self.rank)), ("harvests", Tag::Int(self.harvests)), ("fed", Tag::Int(self.fed))];
        data.insert(RECORD.into(), Tag::compound(own));
        data
    }

    fn trees(self) -> usize {
        self.rank as usize + 1
    }

    fn level(self) -> i32 {
        (1..=POT_LEVELS).take_while(|level| self.harvests >= points(*level)).count() as i32
    }

    /// In tenths of the speed in dirt. `soil` is 1 for dirt. The parts add up, so rare trees stay rare.
    fn speed(self, soil: usize) -> i32 {
        soil_speed(soil) * 10 + self.level() * LEVEL_BONUS + if self.fed > 0 { FOOD_BONUS } else { 0 }
    }
}

/// How many harvests a level needs.
const fn points(level: i32) -> i32 {
    POT_POINTS * level * (level + 1)
}

pub fn register(registrar: &mut dyn Registrar) {
    let old_ids = POTS.map(|(_, old, _)| old);
    let keys = Keys {
        pot: registrar.block_key(POT),
        old: old_ids.iter().map(|id| registrar.block_key(id)).collect(),
        air: registrar.block_key("minecraft:air"),
        soils: std::iter::once("minecraft:dirt").chain(SOILS.iter().map(|(soil, _)| *soil)).map(|id| registrar.item_key(id)).collect(),
        saplings: TREES.iter().map(|(sapling, ..)| registrar.item_key(sapling)).collect(),
        hopper: registrar.item_key("minecraft:hopper"),
        foods: POT_FOOD.iter().map(|(id, _)| registrar.item_key(id)).collect(),
        costs: POT_RANKS.iter().map(|(_, id, ..)| registrar.item_key(id)).collect(),
        grows: POTS.iter().map(|(.., grows)| grows.map(|(item, _)| registrar.item_key(item))).collect(),
    };
    let kind = registrar.block_entity_type(POT).blocks(&[POT]).build();
    let _ = registrar.block_entity_part(&kind, Contents);
    registrar.block_part(keys.pot, Pot);
    // Every face gives what grew and takes fertilizer.
    let grown: Vec<usize> = (POT_IN..GROWN_END).collect();
    let container = ModContainer {
        slots: SLOTS,
        faces: std::array::from_fn(|_| grown.iter().copied().chain([FOOD]).collect()),
        inputs: vec![FOOD],
        outputs: grown,
        menu: Some(POT.into()),
        ..Default::default()
    };
    registrar.block_container(&keys.pot, container);
    registrar.menu_part(POT, Slots);
    let icons = [(SOIL, "soil"), (HOPPER, "hopper"), (FOOD, "food")].into_iter().chain(SAPLINGS.map(|slot| (slot, "sapling")));
    let icons = icons.fold(ScreenExtras::new(), |all, (slot, name)| all.slot_icon(slot, format!("sky_trees:container/slot/pot_{name}")));
    registrar.menu_screen_extras(POT, icons);

    let _ = registrar.block_entity_type("sky_trees:pot").blocks(&old_ids).build();
    for block in &keys.old {
        registrar.block_part(*block, OldPot);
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
    PRESSED.lock().unwrap().clear();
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
    for Grown { dimension, pos, dice } in grown {
        if let Some(level) = host.level(dimension.key().id())
            && let Some(pot) = Held::at(host, level, pos)
        {
            pot.ripen(host, dice);
        }
    }
    let pressed = std::mem::take(&mut *PRESSED.lock().unwrap());
    for (player, pos) in pressed {
        if let Some(player) = host.player(player)
            && let Some(level) = player.level(&*host)
            && let Some(pot) = Held::at(host, level, pos)
        {
            pot.better(host, player);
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
        if (old.is_none() || stored > 1) && slots[POT_IN..GROWN_END].iter().all(Option::is_none) {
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

    fn record(&self, host: &dyn ServerHost) -> Record {
        Record::read(self.entity.data(host).as_ref())
    }

    fn write(&self, host: &mut dyn ServerHost, record: Record) {
        if record != self.record(&*host) {
            let _ = self.entity.merge_data_quiet(host, record.nbt());
        }
        self.tell(host, record);
    }

    /// The screen reads these numbers. Nothing saves them.
    fn tell(&self, host: &mut dyn ServerHost, record: Record) {
        let _ = self.entity.set_data_slots(host, vec![record.rank, record.harvests, record.fed]);
    }

    /// The trees in it, in the order of their slots.
    fn trees(&self, host: &dyn ServerHost, record: Record) -> Vec<usize> {
        let Some(keys) = KEYS.get() else { return Vec::new() };
        SAPLINGS[..record.trees()].iter().filter_map(|slot| self.index(host, *slot, &keys.saplings)).collect()
    }

    /// One harvest: every tree gives something, the fertilizer gets less, and the pot learns.
    fn ripen(&self, host: &mut dyn ServerHost, dice: [Counts; TREES_MAX]) {
        let Some(keys) = KEYS.get() else { return };
        let Some(soil) = self.index(&*host, SOIL, &keys.soils).map(|soil| soil + 1) else { return };
        let mut record = self.record(&*host);
        let trees = self.trees(&*host, record);
        if trees.is_empty() {
            return;
        }
        let food = self.index(&*host, FOOD, &keys.foods).filter(|_| record.fed == 0);
        if let Some(food) = food {
            record.fed = POT_FOOD[food].1;
        }
        let speed = record.speed(soil);
        let mut grown: Vec<(ItemKey, u32)> = Vec::new();
        for (tree, dice) in trees.into_iter().zip(dice) {
            for (item, count) in keys.grows[tree].iter().zip(counts(tree, speed, dice)).filter(|(_, count)| *count > 0) {
                match grown.iter_mut().find(|(known, _)| known == item) {
                    Some((_, sum)) => *sum += count,
                    None => grown.push((*item, count)),
                }
            }
        }
        if !grown.is_empty() && !self.store(host, grown) {
            // Full. It neither learns nor eats.
            return;
        }
        if food.is_some()
            && let Some(stack) = self.slot(&*host, FOOD)
        {
            self.put(host, vec![(FOOD, stack.shrink(1))]);
        }
        record.fed = (record.fed - 1).max(0);
        record.harvests = (record.harvests + 1).min(points(POT_LEVELS));
        self.write(host, record);
        self.show(host);
    }

    /// Puts in what grew, and with a hopper pours in between, as a fast pot can make more than a stack at a time.
    /// Each item has one slot, so none can crowd out the others. False if nothing had room.
    fn store(&self, host: &mut dyn ServerHost, mut grown: Vec<(ItemKey, u32)>) -> bool {
        let hopper = self.slot(&*host, HOPPER).is_some();
        let mut any = false;
        loop {
            let mut slots: Vec<Option<ItemStack>> = (POT_IN..GROWN_END).map(|slot| self.slot(&*host, slot)).collect();
            let mut moved = false;
            for (item, count) in &mut grown {
                let own = slots.iter().position(|held| held.as_ref().is_some_and(|held| held.item() == *item));
                let Some(slot) = own.or_else(|| slots.iter().position(Option::is_none)) else { continue };
                let have = slots[slot].as_ref().map_or(0, |held| held.count());
                let limit = host.max_stack_size(*item).unwrap_or(POT_MAX).min(POT_MAX);
                let fits = limit.saturating_sub(have).min(*count);
                if fits > 0 {
                    slots[slot] = ItemStack::new(*item, have + fits);
                    *count -= fits;
                    moved = true;
                }
            }
            let slots = slots.into_iter().enumerate().map(|(n, stack)| (POT_IN + n, stack)).collect();
            if !moved || !self.put(host, slots) {
                return any;
            }
            any = true;
            if hopper {
                self.pour(host);
            }
            grown.retain(|(_, count)| *count > 0);
            if !hopper || grown.is_empty() {
                return any;
            }
        }
    }

    /// Makes the next rank. The player pays from the inventory.
    fn better(&self, host: &mut dyn ServerHost, player: PlayerRef) {
        let Some(keys) = KEYS.get() else { return };
        let mut record = self.record(&*host);
        let Some((name, _, item, price)) = POT_RANKS.get(record.rank as usize) else { return };
        let cost = keys.costs[record.rank as usize];
        if player.has_infinite_materials(&*host) != Some(true) {
            let mut left = *price;
            let mut changes = Vec::new();
            for (slot, stack) in player.inventory_slots(&*host).unwrap_or_default() {
                // Not what is worn, and not an item with a name or data of its own.
                if slot < 36 && left > 0 && stack.item() == cost {
                    let take = left.min(stack.count());
                    changes.push((slot, stack.shrink(take)));
                    left -= take;
                }
            }
            let paid = left == 0
                && host.transaction(|host, _| changes.into_iter().try_for_each(|(slot, stack)| player.set_inventory_slot(host, slot, stack))).is_ok();
            if !paid {
                let _ = player.action_bar(host, Text::literal(&format!("The {name} needs {price} {item}")));
                return;
            }
        }
        record.rank += 1;
        self.write(host, record);
        self.show(host);
        let at = self.pos.map(|c| f64::from(c) + 0.5);
        self.level.play_sound(host, "minecraft:block.smithing_table.use", at, SoundSource::Blocks, 0.8, 1.0);
        // Only the mod sees this: the step in the Quest Map, then the quest.
        for id in ["skyblock:had/pot_rank", "skyblock:pot_rank"] {
            if let Ok(id) = Identifier::parse(id) {
                let _ = player.award_advancement(host, &id, Some("has"));
            }
        }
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
        for slot in POT_IN..GROWN_END {
            let Some(stack) = self.slot(&*host, slot) else { continue };
            let _ = host.transaction(|host, tx| {
                // One call fills one stack below, so ask until nothing more goes in.
                let mut moved = 0;
                while moved < stack.count() {
                    match below.insert_any(host, tx, &ItemResource::of(&stack), stack.count() - moved) {
                        0 => break,
                        more => moved += more,
                    }
                }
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
        let record = self.record(&*host);
        // One picture is enough: the first tree.
        let tree = self.trees(&*host, record).first().map_or("none", |tree| POTS[*tree].0);
        let rank = record.rank.to_string();
        let hopper = if self.slot(&*host, HOPPER).is_some() { "yes" } else { "no" };
        let stored = if (POT_IN..GROWN_END).any(|slot| self.count(&*host, slot) > 0) { "1" } else { "0" };
        let states = host.block_states();
        let next = [("soil", soil.as_str()), ("tree", tree), ("hopper", hopper), ("stored", stored), ("rank", rank.as_str())]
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
        let record = self.record(&*host);
        let mut count = 1;
        let slot = if let Some(soil) = place(&keys.soils) {
            self.index(&*host, SOIL, &keys.soils).is_none_or(|old| old < soil).then_some(SOIL)?
        } else if let Some(tree) = place(&keys.saplings) {
            let room = &SAPLINGS[..record.trees()];
            match room.iter().find(|slot| self.slot(&*host, **slot).is_none()) {
                Some(slot) => *slot,
                // With one tree a click swaps it. With more, only the screen shows which one goes.
                None if room.len() == 1 => (self.index(&*host, SAPLING, &keys.saplings) != Some(tree)).then_some(SAPLING)?,
                None => {
                    let _ = player.action_bar(host, Text::literal("All places are taken. Swap trees on the pot's screen"));
                    return Some(InteractionResult::SuccessServer);
                }
            }
        } else if stack.item() == keys.hopper {
            self.slot(&*host, HOPPER).is_none().then_some(HOPPER)?
        } else if place(&keys.foods).is_some() {
            let held = self.slot(&*host, FOOD);
            if held.as_ref().is_some_and(|held| held.item() != stack.item()) {
                return None;
            }
            let have = held.map_or(0, |held| held.count());
            count = stack.count().min(host.max_stack_size(stack.item()).unwrap_or(64).saturating_sub(have));
            (count > 0).then_some(FOOD)?
        } else {
            return None;
        };
        let back = self.slot(&*host, slot);
        let now = if slot == FOOD { back.as_ref().map_or(0, |back| back.count()) + count } else { 1 };
        if !self.put(host, vec![(slot, ItemStack::new(stack.item(), now))]) {
            return None;
        }
        if player.has_infinite_materials(&*host) != Some(true) {
            let hand = host.living(player.entity())?;
            if !matches!(hand.set_hand_item(host, click.hand, stack.clone().shrink(count)), Ok(true)) {
                self.put(host, vec![(slot, back)]);
                return None;
            }
        }
        if let Some(back) = back.filter(|_| slot != FOOD) {
            let feet = player.entity().block_position(&*host).unwrap_or(click.pos);
            let _ = self.level.pop_resource(host, feet, back);
        }
        let sound = match slot {
            HOPPER => "minecraft:block.metal.place",
            SOIL | FOOD => "minecraft:item.bone_meal.use",
            _ => "minecraft:block.grass.place",
        };
        let at = click.pos.map(|c| f64::from(c) + 0.5);
        self.level.play_sound(host, sound, at, SoundSource::Blocks, 0.8, 1.0);
        self.settle(host);
        if let Some(soil) = self.index(&*host, SOIL, &keys.soils).map(|soil| soil + 1) {
            // Fertilizer counts from the next harvest on. Say what it will do.
            let record = Record { fed: record.fed.max(i32::from(self.slot(&*host, FOOD).is_some())), ..record };
            let trees = self.trees(&*host, record);
            let speed = record.speed(soil);
            let line = if trees.is_empty() {
                format!("Grows {} times as fast as in dirt. Now add a sapling", tenths(speed))
            } else {
                format!("Grows {} times as fast as in dirt, about {} an hour", tenths(speed), hourly(&trees, speed))
            };
            let _ = player.action_bar(host, Text::literal(&line));
        }
        Some(InteractionResult::SuccessServer)
    }

    /// Everything that is ripe, at the player, so nothing falls off the island.
    fn take(&self, host: &mut dyn ServerHost, click: &BlockClick<'_>) -> Option<InteractionResult> {
        let player = host.player(click.player)?;
        let ripe: Vec<ItemStack> = (POT_IN..GROWN_END).filter_map(|slot| self.slot(&*host, slot)).collect();
        if ripe.is_empty() || !self.put(host, (POT_IN..GROWN_END).map(|slot| (slot, None)).collect()) {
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

/// How many times as fast as in dirt a tree grows in a soil. `soil` is 1 for dirt.
fn soil_speed(soil: usize) -> i32 {
    soil.checked_sub(2).and_then(|n| SOILS.get(n)).map_or(1, |(_, speed)| *speed)
}

/// `42` is 4.2, and `40` is 4.
fn tenths(n: i32) -> String {
    if n % 10 == 0 { (n / 10).to_string() } else { format!("{}.{}", n / 10, n % 10) }
}

/// How many of their main items the trees give in an hour, on average. `speed` is in tenths.
fn hourly(trees: &[usize], speed: i32) -> i64 {
    let yields: i64 = trees.iter().map(|tree| i64::from(POTS[*tree].2[0].1)).sum();
    yields * i64::from(speed) * i64::from(HOUR) / 10_000_000
}

/// What a tree gives. Each die is one of 10000, one for each item. `speed` is in tenths.
fn counts(tree: usize, speed: i32, dice: Counts) -> Counts {
    std::array::from_fn(|n| {
        let yields = (POTS[tree].2[n].1 * speed / 10) as u32;
        // The whole part is sure, the rest is a chance for one more.
        yields / 10_000 + u32::from(dice[n] < yields % 10_000)
    })
}

fn grow(level: &mut dyn LevelWriteHost, event: &RandomTickEvent) {
    // Not `random()`: that is a copy, so every item would get the same roll.
    let mut roll = || level.with_random(|random| random.next_int_bound(10_000).ok()).flatten().and_then(|n| u32::try_from(n).ok()).unwrap_or(10_000);
    let dice = std::array::from_fn(|_| std::array::from_fn(|_| roll()));
    let pos = [event.pos.x, event.pos.y, event.pos.z];
    GROWN.lock().unwrap().push(Grown { dimension: event.dimension, pos, dice });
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
        let record = pot.record(&*host);
        pot.tell(host, record);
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
        if soil > 0 && event.state.property(&states, "tree").ok().flatten().is_some_and(|tree| tree != "none") {
            grow(level, event);
        }
        Flow::Continue
    }

    /// The item of a used pot brings its rank and level.
    fn set_placed_by(&self, host: &mut dyn ServerHost, event: &mut SetPlacedByEvent<'_>) {
        let Some(record) = event.stack.map(Record::of_item).filter(|record| *record != Record::default()) else { return };
        if let Some(pot) = Held::at(host, event.level, event.pos) {
            pot.write(host, record);
            pot.show(host);
        }
    }

    fn use_item_on(&self, host: &mut dyn ServerHost, event: &mut UseItemOnEvent<'_>) -> Option<InteractionResult> {
        click_item(host, event.click)
    }

    fn use_without_item(&self, host: &mut dyn ServerHost, event: &mut UseWithoutItemEvent<'_>) -> Option<InteractionResult> {
        click_empty(host, event.click)
    }
}

/// The pot of an older world, by its tree.
struct OldPot;

#[mod_api::horizon_part]
impl BlockPart for OldPot {
    fn random_tick(&self, level: &mut dyn LevelWriteHost, event: &mut RandomTickEvent) -> Flow {
        // It becomes a Tree Pot first, and that one has the soil and the sapling in its slots.
        grow(level, event);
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
    fn menu_slot_rules(&self, host: &dyn Host, event: &mut MenuSlotRulesEvent<'_>) {
        let Some(keys) = KEYS.get().filter(|_| event.container == MenuContainer::Main) else { return };
        let item = event.stack.item();
        event.may_place = match event.slot {
            SOIL => keys.soils.contains(&item),
            HOPPER => item == keys.hopper,
            FOOD => keys.foods.contains(&item),
            slot => {
                let place = SAPLINGS.iter().position(|sapling| *sapling == slot);
                place.is_some_and(|place| keys.saplings.contains(&item) && place <= rank_of(host, event.context.player, event.context.pos))
            }
        };
        if !(POT_IN..GROWN_END).contains(&event.slot) && event.slot != FOOD {
            event.max_stack = 1;
        }
    }
}

/// The rank as the block shows it, on either side.
fn rank_of(host: &dyn Host, player: Option<u128>, pos: Option<[i32; 3]>) -> usize {
    let state = || {
        let level = host.player(player?)?.level(host)?;
        let state = level.block_state(host, pos?)?;
        state.property(&host.block_states(), "rank").ok().flatten()?.parse().ok()
    };
    state().unwrap_or(0)
}

const WIDTH: f32 = 176.;
/// Where the trees are on the screen, then what grew.
const TREES_AT: [f32; 2] = [8., 40.];
const GROWN_AT: [f32; 2] = [82., 18.];
const ROW: usize = 5;
const BUTTON: [f32; 4] = [110., 75., 58., 13.];
const BAR: [f32; 4] = [8., 86., 90., 3.];
const GREY: u32 = 0xff8b8b8b;
const DARK: u32 = 0xff404040;

fn place(slot: usize) -> [f32; 2] {
    if let Some(n) = SAPLINGS.iter().position(|sapling| *sapling == slot) {
        return [TREES_AT[0] + n as f32 * 18., TREES_AT[1]];
    }
    match slot {
        SOIL => [8., 18.],
        HOPPER => [26., 18.],
        FOOD => [44., 18.],
        _ => {
            let n = slot - POT_IN;
            [GROWN_AT[0] + (n % ROW) as f32 * 18., GROWN_AT[1] + (n / ROW) as f32 * 18.]
        }
    }
}

fn places() -> Vec<Option<[f32; 2]>> {
    (0..SLOTS).map(|slot| Some(place(slot))).collect()
}

fn inside([left, top, width, height]: [f32; 4], [x, y]: [f32; 2]) -> bool {
    (left..left + width).contains(&x) && (top..top + height).contains(&y)
}

/// The record as the server told it. None until the first numbers arrive.
fn told(data: &[i32]) -> Option<Record> {
    let [rank, harvests, fed] = *data else { return None };
    Some(Record { rank: rank.clamp(0, POT_RANKS.len() as i32), harvests, fed })
}

/// The trees and the soil in the pot on the screen.
fn shown(host: &dyn ClientHost) -> Option<(Vec<usize>, usize)> {
    let (keys, menu) = (KEYS.get()?, host.screen_menu()?);
    let find = |slot: usize, items: &[ItemKey]| {
        let item = menu.slot(host, slot)??.item();
        items.iter().position(|known| *known == item)
    };
    let trees = SAPLINGS.iter().filter_map(|slot| find(*slot, &keys.saplings)).collect();
    Some((trees, find(SOIL, &keys.soils)? + 1))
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
    /// A hopper or a pipe puts in fertilizer and nothing else.
    fn can_place_item(&self, event: &mut CanPlaceItemEvent<'_>) -> Option<bool> {
        Some(event.slot as usize == FOOD && KEYS.get()?.foods.contains(&event.stack.item()))
    }

    /// What the item of a broken pot remembers. One that never did anything stacks with new ones.
    fn block_entity_collect_components(&self, event: &mut BlockEntityCollectComponentsEvent<'_>) -> Option<Compound> {
        let record = Record::read(Some(&event.entity.nbt));
        if record == Record::default() {
            return None;
        }
        let trees = if record.rank > 0 { format!("{} trees", record.trees()) } else { "1 tree".into() };
        let line = Tag::compound([
            ("text", Tag::String(format!("Level {}, room for {trees}", record.level()).as_str().into())),
            ("color", Tag::String("aqua".into())),
            ("italic", Tag::Byte(0)),
        ]);
        let mut components = Compound::new();
        components.insert("minecraft:custom_data".into(), Tag::Compound(record.nbt()));
        components.insert("minecraft:lore".into(), Tag::List(vec![line]));
        Some(components)
    }

    fn screen_click(&self, _: &dyn ClientHost, event: &mut ScreenClickEvent<'_>) -> Option<i32> {
        let more = told(event.data).is_some_and(|record| (record.rank as usize) < POT_RANKS.len());
        (more && !event.right && inside(BUTTON, event.at)).then_some(BETTER)
    }

    fn menu_button(&self, _: &mut dyn ServerHost, event: &mut MenuButtonEvent<'_>) {
        if event.context.id == BETTER {
            PRESSED.lock().unwrap().push((event.context.player, event.context.pos));
        }
    }

    fn screen(&self, _: &dyn Host, _: &mut ScreenEvent<'_>) -> Option<Screen> {
        Some(Screen { width: WIDTH, height: 186., slots: places(), inventory_y: 104., inventory_x: 8., ..Default::default() })
    }

    fn screen_draw(&self, host: &dyn ClientHost, event: &mut ScreenDrawEvent<'_>) {
        // An arrow from what goes in to what grows.
        let [x, y] = event.origin;
        event.draw.fill([x + 65., y + 25., 7., 2.], GREY);
        for n in 0..4 {
            let n = n as f32;
            event.draw.fill([x + 72. + n, y + 22. + n, 1., 8. - 2. * n], GREY);
        }
        let Some(record) = told(event.data) else { return };
        for slot in &SAPLINGS[record.trees()..] {
            let [left, top] = place(*slot);
            event.draw.fill([x + left, y + top, 16., 16.], 0xff5a5a5a);
        }
        if let Some((trees, soil)) = shown(host) {
            let speed = record.speed(soil);
            event.draw.text(&format!("{}x: {}/h", tenths(speed), hourly(&trees, speed)), [x + 8., y + 62.], DARK, false);
        }
        let level = record.level();
        event.draw.text(&format!("Level {level}"), [x + 8., y + 75.], DARK, false);
        let part = if level < POT_LEVELS {
            (record.harvests - points(level)) as f32 / (points(level + 1) - points(level)) as f32
        } else {
            1.
        };
        let [left, top, width, height] = BAR;
        event.draw.fill([x + left, y + top, width, height], GREY);
        event.draw.fill([x + left, y + top, width * part, height], 0xff4caf50);
        if (record.rank as usize) < POT_RANKS.len() {
            let [left, top, width, height] = BUTTON;
            event.draw.fill([x + left, y + top, width, height], 0xff373737);
            event.draw.fill([x + left + 1., y + top + 1., width - 2., height - 2.], 0xff6f6f6f);
            event.draw.text("Upgrade", [x + left + 9., y + top + 3.], 0xffffffff, true);
        }
    }

    fn screen_tooltip(&self, host: &dyn ClientHost, event: &mut ScreenTooltipEvent<'_>) {
        let record = told(event.data).unwrap_or_default();
        if inside(BUTTON, event.at)
            && let Some((name, _, item, price)) = POT_RANKS.get(record.rank as usize)
        {
            let cost = KEYS.get().map(|keys| keys.costs[record.rank as usize]);
            let have: u32 = host.local_player().and_then(|player| player.inventory(host)).unwrap_or_default().iter().filter(|stack| Some(stack.item()) == cost).map(|stack| stack.count()).sum();
            event.lines.push((*name).into());
            event.lines.push(format!("Room for {} trees", record.trees() + 1));
            event.lines.push(format!("{}+ {item} ({}/{price})", if have < *price { "\u{a7}c" } else { "\u{a7}a" }, have.min(*price)));
            return;
        }
        let [left, top, width, _] = BAR;
        if inside([left, top - 11., width, 15.], event.at) {
            let level = record.level();
            event.lines.push(format!("Level {level}: {} added to the speed", tenths(level * LEVEL_BONUS)));
            event.lines.push(if level < POT_LEVELS { format!("{} harvests to the next level", points(level + 1) - record.harvests) } else { "The highest level".into() });
            event.lines.push("A broken pot keeps its level and rank".into());
            return;
        }
        let over = (0..SLOTS).find(|slot| {
            let [left, top] = place(*slot);
            inside([left - 1., top - 1., 18., 18.], event.at)
        });
        let Some(slot) = over else { return };
        match slot {
            SOIL => event.lines.push("Rich Pot Soil: 2 times as fast as dirt. Living Pot Soil: 4 times".into()),
            HOPPER => event.lines.push("Optional: a hopper fills the container below".into()),
            FOOD => {
                event.lines.push(format!("Optional: Leaf Compost or Bone Meal adds {} to the speed", tenths(FOOD_BONUS)));
                event.lines.push(format!("Lasts for {} more harvests", record.fed));
            }
            slot => match SAPLINGS.iter().position(|sapling| *sapling == slot) {
                Some(n) if n < record.trees() => event.lines.push("The sapling of a tree to grow".into()),
                Some(n) => event.lines.push(format!("The {} opens this place", POT_RANKS[n - 1].0)),
                None => {}
            },
        }
    }
}
