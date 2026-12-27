//! A Flux Networks device joins a network only by an operator's command, because the port has no screen for it yet.
//! In a world for one player all of them belong together, so each one joins when it is placed.
use mod_api::{EntityPlaceEvent, EntityRef, PermissionLevel, ServerHost};
use std::sync::Mutex;

const DEVICES: [&str; 5] = ["flux_plug", "flux_point", "basic_flux_storage", "herculean_flux_storage", "gargantuan_flux_storage"];
const NETWORK: u32 = 1;
/// Task tokens from here on are for placed devices. The machines count up from 0.
const TOKENS: u64 = 1 << 32;

/// The devices that are being placed: the event comes before the block is there.
static PLACED: Mutex<Vec<(u64, EntityRef, [i32; 3])>> = Mutex::new(Vec::new());

pub fn forget() {
    PLACED.lock().unwrap().clear();
}

pub fn place(host: &mut dyn ServerHost, event: &EntityPlaceEvent) {
    let block = event.state.block().id(&*host).to_string();
    let Some(placer) = event.placer else { return };
    if !block.strip_prefix("fluxnetworks:").is_some_and(|id| DEVICES.contains(&id)) {
        return;
    }
    let mut placed = PLACED.lock().unwrap();
    let token = placed.iter().map(|(token, ..)| token + 1).max().unwrap_or(TOKENS);
    if host.schedule_entity_task(placer, 1, token).is_ok() {
        placed.push((token, placer, [event.pos.x, event.pos.y, event.pos.z]));
    }
}

/// True when the task was one of these.
pub fn join(host: &mut dyn ServerHost, token: u64) -> bool {
    let due = {
        let mut placed = PLACED.lock().unwrap();
        let index = placed.iter().position(|(t, ..)| *t == token);
        index.map(|index| placed.swap_remove(index))
    };
    if let Some((_, placer, [x, y, z])) = due {
        let line = format!("fluxnetworks network {NETWORK} {x} {y} {z}");
        placer.run_command_silent(host, &line, PermissionLevel::Gamemasters);
    }
    token >= TOKENS
}
