//! Safety checks use live blocks. A saved landing is only a candidate, not a teleport guarantee.
use mod_api::{
    BlockFace, ClientHost, GameMode, HostBlockStates, LevelRef, LightLayer, ParticleKey,
    ParticleOptions, PlayerRef, ServerHost, SupportType, Text,
};
use std::collections::HashMap;
use std::sync::{LazyLock, Mutex, OnceLock};

pub static MARKER: OnceLock<ParticleKey> = OnceLock::new();
const OVERWORLD: &str = "minecraft:overworld";
const IDLE_TICKS: u32 = 120 * 20;
const RADIUS: i32 = 5;
type Pos = [i32; 3];
static LANDINGS: LazyLock<Mutex<HashMap<u128, Pos>>> = LazyLock::new(Default::default);

pub fn reset() {
    LANDINGS.lock().unwrap().clear();
}

fn clear(host: &dyn ServerHost, level: LevelRef, [x, y, z]: Pos) -> bool {
    [y, y + 1].into_iter().all(|h| {
        level
            .block_state(host, [x, h, z])
            .and_then(|state| host.block_states().is_air(state))
            == Some(true)
    })
}

fn safe(host: &dyn ServerHost, level: LevelRef, pos: Pos) -> bool {
    let [x, y, z] = pos;
    let floor = [x, y - 1, z];
    level.block_face_sturdy(host, floor, BlockFace::Up, SupportType::Full) == Some(true)
        && level.block_state(host, floor).is_some_and(|s| {
            !matches!(
                s.block().id(host).as_str(),
                "minecraft:magma_block"
                    | "minecraft:cactus"
                    | "minecraft:campfire"
                    | "minecraft:soul_campfire"
            )
        })
        && clear(host, level, pos)
}

pub fn check(host: &mut dyn ServerHost, player: PlayerRef) {
    let entity = player.entity();
    if entity.tick_count(&*host).is_some_and(|n| n % 4 != 0)
        || player.game_mode(&*host) != Some(GameMode::Survival)
        || entity.is_alive(&*host) != Some(true)
        || player
            .dimension(&*host)
            .is_none_or(|dim| dim.to_string() != OVERWORLD)
    {
        return;
    }
    let Some(level) = player.level(&*host) else {
        return;
    };
    let Some(pos) = entity.block_position(&*host) else {
        return;
    };
    let id = player.uuid();
    if entity.on_ground(&*host) == Some(true) {
        if LANDINGS.lock().unwrap().get(&id) != Some(&pos) && safe(host, level, pos) {
            LANDINGS.lock().unwrap().insert(id, pos);
        }
        return;
    }
    if !level
        .height(&*host)
        .is_some_and(|(min, _)| pos[1] < min - 4)
    {
        return;
    }
    let Some(target) = LANDINGS.lock().unwrap().get(&id).copied() else {
        return;
    };
    if !safe(host, level, target) {
        LANDINGS.lock().unwrap().remove(&id);
        return;
    }
    let [x, y, z] = target.map(f64::from);
    if entity.teleport_to(host, [x + 0.5, y, z + 0.5], None) {
        entity.set_velocity(host, [0.; 3]);
        entity.reset_fall_distance(host);
        let _ = player.action_bar(host, Text::literal("Back on solid ground"));
    }
}

/// A short, on-demand overlay. Ignore daylight so it also finds tonight's spawn risks.
pub fn scan(host: &mut dyn ServerHost, player: PlayerRef) -> Option<()> {
    let level = player.level(&*host)?;
    let dimension = player.dimension(&*host)?.to_string();
    if dimension != OVERWORLD {
        return None;
    }
    let [x, y, z] = player.entity().block_position(&*host)?;
    let mut marks = Vec::new();
    for a in x - RADIUS..=x + RADIUS {
        for b in z - RADIUS..=z + RADIUS {
            let at = [a, y, b];
            if crate::torch::guards(&dimension, at) {
                continue;
            }
            let Some(state) = level.block_state(&*host, [a, y - 1, b]) else {
                continue;
            };
            if host
                .block_states()
                .is_valid_spawn(state, "minecraft:zombie")
                == Some(true)
                && level.brightness(&*host, LightLayer::Block, at) == Some(0)
                && clear(host, level, at)
            {
                marks.push([a as f64 + 0.5, y as f64 + 0.12, b as f64 + 0.5]);
            }
        }
    }
    let particle = ParticleOptions::simple(*MARKER.get()?);
    if !marks.is_empty() {
        level.send_particles_at(host, &particle, None, &marks, [0.; 3], 0., 1);
    }
    let _ = player.action_bar(
        host,
        Text::literal(format!(
            "{} unlit spawn candidates on this floor",
            marks.len()
        )),
    );
    Some(())
}

#[derive(Default)]
struct Idle {
    ticks: u32,
    look: Option<[f32; 2]>,
}

static IDLE: Mutex<Idle> = Mutex::new(Idle {
    ticks: 0,
    look: None,
});

pub fn active() {
    IDLE.lock().unwrap().ticks = 0;
}

pub fn idle(host: &mut dyn ClientHost) {
    if !host.playing() || host.is_paused() {
        active();
        return;
    }
    let look = host.local_rotation();
    let mut idle = IDLE.lock().unwrap();
    if look.is_none() || idle.look != look {
        idle.look = look;
        idle.ticks = 0;
        return;
    }
    idle.ticks += 1;
    if idle.ticks < IDLE_TICKS {
        return;
    }
    idle.ticks = 0;
    drop(idle);
    // Never close an inventory or pause an external server. Held controls count as activity.
    if host
        .client_session()
        .client_server()
        .is_some_and(|s| s.integrated_local)
        && ![
            "forward", "back", "left", "right", "jump", "attack", "use", "sneak",
        ]
        .iter()
        .any(|name| {
            host.mapping_physical_down(&format!("key.{name}"))
                .ok()
                .flatten()
                == Some(true)
        })
    {
        host.open_pause_screen();
    }
}
