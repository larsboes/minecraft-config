//! The Mega Torch: no monster spawns by itself within its reach.
//! The torches of loaded chunks are kept in memory, so a spawn attempt costs one short list and no block lookup.
use mod_api::{
    AffectNeighborsAfterRemovalEvent, BlockEntityOnLoadEvent, BlockEntityPart, BlockPart, HostSide, LevelHost, LevelWriteHost, OnPlaceEvent,
    Flow, Registrar,
};
use std::collections::HashMap;
use std::sync::{Mutex, OnceLock};

const ID: &str = "sky_trees:mega_torch";
/// To each side, and up and down. guide.ts and trees.ts tell the player.
const TORCH_REACH: i32 = 64;

static TORCHES: OnceLock<Mutex<HashMap<String, Vec<[i32; 3]>>>> = OnceLock::new();

fn torches() -> &'static Mutex<HashMap<String, Vec<[i32; 3]>>> {
    TORCHES.get_or_init(|| Mutex::new(HashMap::new()))
}

pub fn register(registrar: &mut dyn Registrar) {
    let kind = registrar.block_entity_type(ID).blocks(&[ID]).build();
    let _ = registrar.block_entity_part(&kind, Torch);
}

pub fn forget() {
    torches().lock().unwrap().clear();
}

pub fn guards(dimension: &str, pos: [i32; 3]) -> bool {
    let map = torches().lock().unwrap();
    map.get(dimension).is_some_and(|list| {
        list.iter().any(|at| at.iter().zip(pos).all(|(a, b)| (a - b).abs() <= TORCH_REACH))
    })
}

fn add(dimension: String, pos: [i32; 3]) {
    let mut map = torches().lock().unwrap();
    let list = map.entry(dimension).or_default();
    if !list.contains(&pos) {
        list.push(pos);
    }
}

struct Torch;

#[mod_api::horizon_part]
impl BlockPart for Torch {
    fn on_place(&self, _: &mut dyn LevelWriteHost, event: &mut OnPlaceEvent) -> Flow {
        add(event.dimension.key().id().to_string(), [event.pos.x, event.pos.y, event.pos.z]);
        Flow::Continue
    }

    fn affect_neighbors_after_removal(&self, _: &dyn LevelHost, event: &mut AffectNeighborsAfterRemovalEvent<'_>) {
        let pos = [event.pos.x, event.pos.y, event.pos.z];
        let mut map = torches().lock().unwrap();
        if let Some(list) = map.get_mut(event.dimension.key().id()) {
            list.retain(|at| *at != pos);
        }
    }
}

#[mod_api::horizon_part]
impl BlockEntityPart for Torch {
    fn block_entity_on_load(&self, host: HostSide, event: &mut BlockEntityOnLoadEvent) {
        if let HostSide::Server(host) = host {
            if let Some(dimension) = event.level.dimension().id(&*host) {
                add(dimension, event.pos);
            }
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn guards_its_reach_and_dimension_only() {
        add("a:here".into(), [0, 64, 0]);
        assert!(guards("a:here", [TORCH_REACH, 0, -TORCH_REACH]));
        assert!(!guards("a:here", [TORCH_REACH + 1, 64, 0]));
        assert!(!guards("a:there", [0, 64, 0]));
        forget();
        assert!(!guards("a:here", [0, 64, 0]));
    }
}
