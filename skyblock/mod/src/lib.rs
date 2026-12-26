//! Sky Trees: saplings that grow resource trees, pots that grow them in one block, and a sieve.
//! Nothing here runs on every tick. Saplings and pots use vanilla's random ticks, the sieve runs on
//! a click, and a pot's items are read only when a hopper or pipe asks.
use mod_api::{
    BlockGrowFeatureEvent, BlockKey, BlockPart, BlockState, BlockUpdateFlags, Flow, Hooks,
    HostBlockStates, ITEMS, InteractionResult, ItemKey, ItemResource, ItemStack, LevelRandomHost,
    LevelRef, LevelWriteHost,
    RandomSource, RandomTickEvent, Registrar, RegistrationContext, ResourceHandler, ServerHost,
    SoundSource, Transaction, UseItemOnEvent, UseWithoutItemEvent,
};
use std::sync::OnceLock;

include!("trees.generated.rs");

const STORED: &str = "stored";

#[derive(Default)]
pub struct Mod {
    saplings: OnceLock<Vec<BlockKey>>,
}

#[mod_api::horizon_mod]
impl Hooks for Mod {
    fn register(&self, registrar: &mut dyn Registrar, _: &RegistrationContext) {
        let keys = TREES.iter().map(|(sapling, _)| registrar.block_key(sapling));
        let _ = self.saplings.set(keys.collect());
        for (pot, drop, chance) in POTS {
            let block = registrar.block_key(pot);
            let drop = registrar.item_key(drop);
            registrar.block_part(block, Pot { drop, chance });
            registrar.block_capability(&ITEMS, &block, move |_, at, _, _| {
                let (level, pos) = (at.level, at.pos);
                Some(Box::new(PotItems { level, pos, drop }) as Box<dyn ResourceHandler<ItemResource>>)
            });
        }
        let sieve = registrar.block_key("sky_trees:sieve");
        registrar.block_part(sieve, Sieve);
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
}

#[mod_api::horizon_part]
impl BlockPart for Pot {
    fn random_tick(&self, level: &mut dyn LevelWriteHost, event: &mut RandomTickEvent) -> Flow {
        let lucky = level
            .random()
            .and_then(|mut random| random.next_int_bound(10_000).ok())
            .is_some_and(|roll| roll < self.chance);
        let stored = count(event.state.property(&level.block_states(), STORED).ok().flatten());
        if lucky && stored < POT_MAX {
            let next = (stored + 1).to_string();
            if let Ok(state) = event.state.with(&level.block_states(), STORED, &next) {
                let at = [event.pos.x, event.pos.y, event.pos.z];
                level.set_block(at, state, BlockUpdateFlags::CLIENTS);
            }
        }
        Flow::Continue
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
