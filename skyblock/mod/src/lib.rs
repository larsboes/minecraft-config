//! Sky Trees: a sapling of this mod grows its own tree instead of an oak.
//! The game decides when it grows, by vanilla's light and random-tick rules. The mod runs only then.
use mod_api::{
    BlockGrowFeatureEvent, BlockKey, Flow, Hooks, LevelRandomHost, Registrar, RegistrationContext,
};
use std::sync::OnceLock;

include!("trees.generated.rs");

#[derive(Default)]
pub struct Mod {
    saplings: OnceLock<Vec<BlockKey>>,
}

#[mod_api::horizon_mod]
impl Hooks for Mod {
    fn register(&self, registrar: &mut dyn Registrar, _: &RegistrationContext) {
        let keys = TREES.iter().map(|(sapling, _)| registrar.block_key(sapling));
        let _ = self.saplings.set(keys.collect());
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
