//! Tree pots. A random tick decides how much grew. Each item has its own slot. The drops go in at the next
//! server tick, and with a hopper built in, straight on into the container below.
use super::*;

/// "0" while the pot is empty, else the ripe crown shows. Older worlds kept the number of drops here.
const STORED: &str = "stored";
const SOIL: &str = "soil";
/// "yes" once a hopper was used on the pot.
const HOPPER: &str = "hopper";

type Items = [ItemKey; POT_SLOTS];
type Counts = [u32; POT_SLOTS];

/// Each pot's block and what it grows, by slot.
static DROPS: OnceLock<Vec<(BlockKey, Items)>> = OnceLock::new();
static AIR: OnceLock<BlockKey> = OnceLock::new();
/// The pots that grew since the last server tick, and how much. A random tick cannot reach a slot.
static GROWN: Mutex<Vec<(LevelDimension, [i32; 3], Counts)>> = Mutex::new(Vec::new());

pub fn register(registrar: &mut dyn Registrar) {
    let ids = POTS.map(|(pot, ..)| pot);
    let kind = registrar.block_entity_type("sky_trees:pot").blocks(&ids).build();
    let _ = registrar.block_entity_part(&kind, Contents);
    let soils = SOILS.map(|(soil, _)| registrar.item_key(soil));
    let hopper = registrar.item_key("minecraft:hopper");
    let mut drops = Vec::new();
    for (pot, grows) in POTS {
        let block = registrar.block_key(pot);
        drops.push((block, grows.map(|(item, _)| registrar.item_key(item))));
        registrar.block_part(block, Pot { yields: grows.map(|(_, yields)| yields), soils, hopper });
        // Every face gives from every slot. None puts into them.
        let container = ModContainer {
            slots: POT_SLOTS,
            faces: std::array::from_fn(|_| (0..POT_SLOTS).collect()),
            outputs: (0..POT_SLOTS).collect(),
            ..Default::default()
        };
        registrar.block_container(&block, container);
    }
    let _ = DROPS.set(drops);
    let _ = AIR.set(registrar.block_key("minecraft:air"));
}

pub fn is_pot(block: BlockKey) -> bool {
    drops_of(block).is_some()
}

pub fn forget() {
    GROWN.lock().unwrap().clear();
}

/// Puts what grew into the pots.
pub fn harvest(host: &mut dyn ServerHost) {
    let grown = std::mem::take(&mut *GROWN.lock().unwrap());
    for (dimension, pos, amount) in grown {
        if let Some(level) = host.level(dimension.key().id()) {
            let _ = ripen(host, level, pos, amount);
        }
    }
}

fn drops_of(block: BlockKey) -> Option<Items> {
    DROPS.get()?.iter().find(|(key, _)| *key == block).map(|(_, drops)| *drops)
}

/// Only the resource, as pots of older worlds held it.
fn only(count: u32) -> Counts {
    std::array::from_fn(|slot| if slot == 0 { count } else { 0 })
}

/// A pot at one place, with its slots.
struct Held {
    level: LevelRef,
    pos: [i32; 3],
    drops: Items,
    entity: BlockEntityRef,
}

impl Held {
    /// A pot from an older world has no slots yet. Its first use makes them and moves the drops over.
    fn at(host: &mut dyn ServerHost, level: LevelRef, pos: [i32; 3]) -> Option<Self> {
        let state = level.block_state(&*host, pos)?;
        let drops = drops_of(state.block())?;
        let old = property(host, state, STORED);
        if let Some(entity) = host.block_entity(level, pos) {
            let held = Self { level, pos, drops, entity };
            // Above 1 only an older world wrote it. A 1 can also be a slot that was just emptied.
            if old > 1 && held.counts(&*host) == only(0) {
                held.set(host, only(old));
            }
            return Some(held);
        }
        // The game makes the slots only for a block that is placed, not for one that changes its state.
        let air = BlockState::of(&host.block_states(), *AIR.get()?, &[]).ok()?;
        level.set_block(host, pos, air, BlockUpdateFlags::CLIENTS).ok()?;
        level.set_block(host, pos, state, BlockUpdateFlags::CLIENTS).ok()?;
        let held = Self { level, pos, drops, entity: host.block_entity(level, pos)? };
        held.set(host, only(old));
        Some(held)
    }

    fn counts(&self, host: &dyn ServerHost) -> Counts {
        std::array::from_fn(|slot| self.entity.item_slot(host, slot as u32).ok().flatten().map_or(0, |stack| stack.count()))
    }

    /// Writes all slots or none. The game answers false for a slot that stays the same, so those are left out.
    fn set(&self, host: &mut dyn ServerHost, counts: Counts) -> bool {
        let have = self.counts(&*host);
        let done = host.transaction(|host, tx| {
            for (slot, (item, count)) in (0..).zip(self.drops.into_iter().zip(counts)) {
                if have[slot as usize] == count {
                    continue;
                }
                if !matches!(self.entity.set_item_slot(host, tx, slot, ItemStack::new(item, count)), Ok(true)) {
                    return Err(());
                }
            }
            Ok(())
        });
        let _ = self.entity.set_changed(host);
        // The transaction may have failed, so the crown follows what is really there.
        let held = self.counts(&*host);
        show(host, self.level, self.pos, &held);
        done.is_ok()
    }

    /// Moves what fits into the container below. The rest stays for the next time.
    fn pour(&self, host: &mut dyn ServerHost) {
        let [x, y, z] = self.pos;
        let Some(below) = self.level.capability(host, &ITEMS, [x, y - 1, z], Some(Direction::Up)) else {
            return;
        };
        let counts = self.counts(&*host);
        // One transaction per item, so one without room does not hold up the others.
        for (slot, (item, have)) in (0..).zip(self.drops.into_iter().zip(counts)) {
            let Some(stack) = ItemStack::new(item, have) else { continue };
            let _ = host.transaction(|host, tx| {
                let moved = below.insert_any(host, tx, &ItemResource::of(&stack), have);
                let left = ItemStack::new(item, have.saturating_sub(moved));
                match self.entity.set_item_slot(host, tx, slot, left) {
                    Ok(true) if moved > 0 => Ok(moved),
                    _ => Err(()),
                }
            });
        }
        let left = self.counts(&*host);
        if left != counts {
            let _ = self.entity.set_changed(host);
            show(host, self.level, self.pos, &left);
        }
    }
}

fn ripen(host: &mut dyn ServerHost, level: LevelRef, pos: [i32; 3], grown: Counts) -> Option<()> {
    let pot = Held::at(host, level, pos)?;
    let have = pot.counts(&*host);
    let next = std::array::from_fn(|slot| {
        let limit = host.max_stack_size(pot.drops[slot]).unwrap_or(POT_MAX).min(POT_MAX);
        (have[slot] + grown[slot]).min(limit).max(have[slot])
    });
    if next != have {
        pot.set(host, next);
    }
    if has_hopper(&*host, level, pos) {
        pot.pour(host);
    }
    Some(())
}

fn has_hopper(host: &dyn ServerHost, level: LevelRef, pos: [i32; 3]) -> bool {
    let states = host.block_states();
    let state = level.block_state(host, pos);
    state.and_then(|s| s.property(&states, HOPPER).ok().flatten()) == Some("yes")
}

fn property(host: &dyn ServerHost, state: BlockState, key: &str) -> u32 {
    count(state.property(&host.block_states(), key).ok().flatten())
}

/// The crown is ripe while there is something to take.
fn show(host: &mut dyn ServerHost, level: LevelRef, pos: [i32; 3], held: &Counts) {
    let Some(state) = level.block_state(&*host, pos) else { return };
    let ripe = u32::from(held.iter().any(|count| *count > 0));
    if property(host, state, STORED) != ripe {
        if let Ok(next) = state.with(&host.block_states(), STORED, &ripe.to_string()) {
            let _ = level.set_block(host, pos, next, BlockUpdateFlags::CLIENTS);
        }
    }
}

fn soil_speed(soil: u32) -> i32 {
    let index = (soil as usize).checked_sub(1);
    index.and_then(|i| SOILS.get(i)).map_or(1, |(_, speed)| *speed)
}

struct Pot {
    /// What a random tick adds to each slot on average, times 10000.
    yields: [i32; POT_SLOTS],
    soils: [ItemKey; SOILS.len()],
    hopper: ItemKey,
}

impl Pot {
    /// Soil and hopper go into the pot. Better soil gives the old one back.
    fn fit(&self, host: &mut dyn ServerHost, click: &BlockClick<'_>) -> Option<InteractionResult> {
        let stack = click.stack?;
        let level = host.level(click.dimension.key().id())?;
        let player = host.player(click.player)?;
        let state = level.block_state(&*host, click.pos)?;
        let states = host.block_states();
        let mut back = None;
        let next = if stack.item() == self.hopper {
            // Another one is meant to be placed.
            if has_hopper(&*host, level, click.pos) {
                return None;
            }
            state.with(&states, HOPPER, "yes").ok()?
        } else {
            let soil = self.soils.iter().position(|item| *item == stack.item())? + 1;
            let old = property(host, state, SOIL) as usize;
            if soil <= old {
                return Some(InteractionResult::Consume);
            }
            back = old.checked_sub(1).and_then(|i| ItemStack::new(self.soils[i], 1));
            state.with(&states, SOIL, &soil.to_string()).ok()?
        };
        if !level.set_block(host, click.pos, next, BlockUpdateFlags::CLIENTS).ok()? {
            return None;
        }
        if player.has_infinite_materials(&*host) != Some(true) {
            let hand = host.living(player.entity())?;
            if !hand.set_hand_item(host, click.hand, stack.clone().shrink(1)).ok()? {
                return None;
            }
        }
        if let Some(back) = back {
            let feet = player.entity().block_position(&*host).unwrap_or(click.pos);
            let _ = level.pop_resource(host, feet, back);
        }
        let sound = if stack.item() == self.hopper { "minecraft:block.metal.place" } else { "minecraft:item.bone_meal.use" };
        let at = click.pos.map(|c| f64::from(c) + 0.5);
        level.play_sound(host, sound, at, SoundSource::Blocks, 0.8, 1.0);
        // What waits in the pot goes down at once.
        if has_hopper(&*host, level, click.pos)
            && let Some(pot) = Held::at(host, level, click.pos)
        {
            pot.pour(host);
        }
        Some(InteractionResult::SuccessServer)
    }

    /// Everything that is ripe, at the player, so nothing falls off the island.
    fn take(&self, host: &mut dyn ServerHost, click: &BlockClick<'_>) -> Option<InteractionResult> {
        let level = host.level(click.dimension.key().id())?;
        let player = host.player(click.player)?;
        let pot = Held::at(host, level, click.pos)?;
        let counts = pot.counts(&*host);
        if counts == only(0) || !pot.set(host, only(0)) {
            return None;
        }
        let feet = player.entity().block_position(&*host).unwrap_or(click.pos);
        for stack in pot.drops.into_iter().zip(counts).filter_map(|(item, count)| ItemStack::new(item, count)) {
            let _ = level.pop_resource(host, feet, stack);
        }
        Some(InteractionResult::SuccessServer)
    }
}

#[mod_api::horizon_part]
impl BlockPart for Pot {
    fn random_tick(&self, level: &mut dyn LevelWriteHost, event: &mut RandomTickEvent) -> Flow {
        let soil = count(event.state.property(&level.block_states(), SOIL).ok().flatten());
        let grown = self.yields.map(|yields| {
            // Not `random()`: that is a copy, so every item would get the same roll.
            let roll = level.with_random(|random| random.next_int_bound(10_000).ok()).flatten().unwrap_or(10_000);
            let yields = yields * soil_speed(soil);
            // The whole part is sure, the rest is a chance for one more.
            u32::try_from(yields / 10_000).unwrap_or(0) + u32::from(roll < yields % 10_000)
        });
        let pos = [event.pos.x, event.pos.y, event.pos.z];
        GROWN.lock().unwrap().push((event.dimension, pos, grown));
        Flow::Continue
    }

    fn use_item_on(&self, host: &mut dyn ServerHost, event: &mut UseItemOnEvent<'_>) -> Option<InteractionResult> {
        self.fit(host, event.click).or_else(|| self.take(host, event.click))
    }

    fn use_without_item(&self, host: &mut dyn ServerHost, event: &mut UseWithoutItemEvent<'_>) -> Option<InteractionResult> {
        self.take(host, event.click)
    }
}

/// The pot's slots. The game drops what is in them when the pot breaks.
struct Contents;

#[mod_api::horizon_part]
impl BlockPart for Contents {
    /// A hopper or pipe took something.
    fn contents_changed(&self, host: &mut dyn ServerHost, event: &mut ContentsChangedEvent) {
        let pos = [event.pos.x, event.pos.y, event.pos.z];
        if let Some(pot) = Held::at(host, event.level, pos) {
            let counts = pot.counts(&*host);
            show(host, event.level, pos, &counts);
        }
    }
}

#[mod_api::horizon_part]
impl BlockEntityPart for Contents {}
