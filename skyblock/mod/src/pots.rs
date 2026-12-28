//! Tree pots. A random tick decides how much grew. The drops go into the pot's own slot at the next
//! server tick, and with a hopper built in, straight on into the container below.
use super::*;

/// "0" while the pot is empty, else the ripe crown shows. Older worlds kept the number of drops here.
const STORED: &str = "stored";
const SOIL: &str = "soil";
/// "yes" once a hopper was used on the pot.
const HOPPER: &str = "hopper";

/// Each pot's block and what it grows.
static DROPS: OnceLock<Vec<(BlockKey, ItemKey)>> = OnceLock::new();
static AIR: OnceLock<BlockKey> = OnceLock::new();
/// The pots that grew since the last server tick, and how much. A random tick cannot reach a slot.
static GROWN: Mutex<Vec<(LevelDimension, [i32; 3], u32)>> = Mutex::new(Vec::new());

pub fn register(registrar: &mut dyn Registrar) {
    let ids = POTS.map(|(pot, ..)| pot);
    let kind = registrar.block_entity_type("sky_trees:pot").blocks(&ids).build();
    let _ = registrar.block_entity_part(&kind, Contents);
    let soils = SOILS.map(|(soil, _)| registrar.item_key(soil));
    let hopper = registrar.item_key("minecraft:hopper");
    let mut drops = Vec::new();
    for (pot, drop, yields) in POTS {
        let block = registrar.block_key(pot);
        drops.push((block, registrar.item_key(drop)));
        registrar.block_part(block, Pot { yields, soils, hopper });
        // Every face gives from the one slot. None puts into it.
        let container = ModContainer {
            slots: 1,
            faces: std::array::from_fn(|_| vec![0]),
            outputs: vec![0],
            ..Default::default()
        };
        registrar.block_container(&block, container);
    }
    let _ = DROPS.set(drops);
    let _ = AIR.set(registrar.block_key("minecraft:air"));
}

pub fn is_pot(block: BlockKey) -> bool {
    drop_of(block).is_some()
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

fn drop_of(block: BlockKey) -> Option<ItemKey> {
    DROPS.get()?.iter().find(|(key, _)| *key == block).map(|(_, drop)| *drop)
}

/// A pot at one place, with its slot.
struct Held {
    level: LevelRef,
    pos: [i32; 3],
    drop: ItemKey,
    entity: BlockEntityRef,
}

impl Held {
    /// A pot from an older world has no slot yet. Its first use makes one and moves the drops over.
    fn at(host: &mut dyn ServerHost, level: LevelRef, pos: [i32; 3]) -> Option<Self> {
        let state = level.block_state(&*host, pos)?;
        let drop = drop_of(state.block())?;
        let old = property(host, state, STORED);
        if let Some(entity) = host.block_entity(level, pos) {
            let held = Self { level, pos, drop, entity };
            // Above 1 only an older world wrote it. A 1 can also be a slot that was just emptied.
            if old > 1 && held.count(&*host) == 0 {
                held.set(host, old);
            }
            return Some(held);
        }
        // The game makes a slot only for a block that is placed, not for one that changes its state.
        let air = BlockState::of(&host.block_states(), *AIR.get()?, &[]).ok()?;
        level.set_block(host, pos, air, BlockUpdateFlags::CLIENTS).ok()?;
        level.set_block(host, pos, state, BlockUpdateFlags::CLIENTS).ok()?;
        let held = Self { level, pos, drop, entity: host.block_entity(level, pos)? };
        held.set(host, old);
        Some(held)
    }

    fn count(&self, host: &dyn ServerHost) -> u32 {
        self.entity.item_slot(host, 0).ok().flatten().map_or(0, |stack| stack.count())
    }

    fn set(&self, host: &mut dyn ServerHost, count: u32) -> bool {
        let stack = ItemStack::new(self.drop, count);
        let done = host.transaction(|host, tx| match self.entity.set_item_slot(host, tx, 0, stack) {
            Ok(true) => Ok(()),
            _ => Err(()),
        });
        let _ = self.entity.set_changed(host);
        show(host, self.level, self.pos, count);
        done.is_ok()
    }

    /// Moves what fits into the container below. The rest stays for the next time.
    fn pour(&self, host: &mut dyn ServerHost) {
        let [x, y, z] = self.pos;
        let Some(below) = self.level.capability(host, &ITEMS, [x, y - 1, z], Some(Direction::Up)) else {
            return;
        };
        let have = self.count(&*host);
        let Some(stack) = ItemStack::new(self.drop, have) else { return };
        let moved = host.transaction(|host, tx| {
            let moved = below.insert_any(host, tx, &ItemResource::of(&stack), have);
            let left = ItemStack::new(self.drop, have.saturating_sub(moved));
            match self.entity.set_item_slot(host, tx, 0, left) {
                Ok(true) if moved > 0 => Ok(moved),
                _ => Err(()),
            }
        });
        if let Ok(moved) = moved {
            let _ = self.entity.set_changed(host);
            show(host, self.level, self.pos, have.saturating_sub(moved));
        }
    }
}

fn ripen(host: &mut dyn ServerHost, level: LevelRef, pos: [i32; 3], amount: u32) -> Option<()> {
    let pot = Held::at(host, level, pos)?;
    let limit = host.max_stack_size(pot.drop).unwrap_or(POT_MAX).min(POT_MAX);
    let have = pot.count(&*host);
    let next = (have + amount).min(limit);
    if next > have {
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
fn show(host: &mut dyn ServerHost, level: LevelRef, pos: [i32; 3], amount: u32) {
    let Some(state) = level.block_state(&*host, pos) else { return };
    let ripe = u32::from(amount > 0);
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
    /// What a random tick adds on average, times 10000.
    yields: i32,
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
        let stack = ItemStack::new(pot.drop, pot.count(&*host))?;
        if !pot.set(host, 0) {
            return None;
        }
        let feet = player.entity().block_position(&*host).unwrap_or(click.pos);
        let _ = level.pop_resource(host, feet, stack);
        Some(InteractionResult::SuccessServer)
    }
}

#[mod_api::horizon_part]
impl BlockPart for Pot {
    fn random_tick(&self, level: &mut dyn LevelWriteHost, event: &mut RandomTickEvent) -> Flow {
        let roll = level
            .random()
            .and_then(|mut random| random.next_int_bound(10_000).ok())
            .unwrap_or(10_000);
        let soil = count(event.state.property(&level.block_states(), SOIL).ok().flatten());
        let yields = self.yields * soil_speed(soil);
        // The whole part is sure, the rest is a chance for one more.
        let grown = u32::try_from(yields / 10_000).unwrap_or(0) + u32::from(roll < yields % 10_000);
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

/// The pot's slot. The game drops what is in it when the pot breaks.
struct Contents;

#[mod_api::horizon_part]
impl BlockPart for Contents {
    /// A hopper or pipe took something.
    fn contents_changed(&self, host: &mut dyn ServerHost, event: &mut ContentsChangedEvent) {
        let pos = [event.pos.x, event.pos.y, event.pos.z];
        if let Some(pot) = Held::at(host, event.level, pos) {
            let count = pot.count(&*host);
            show(host, event.level, pos, count);
        }
    }
}

#[mod_api::horizon_part]
impl BlockEntityPart for Contents {}
