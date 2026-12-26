//! The Crown of the Sky: a click lets the player fly as in creative mode, and the next one stops it.
//! Nothing runs while they fly.
use mod_api::{HostSide, InteractionResult, ItemPart, ServerHost, Text, UseItemEvent};
use std::sync::Mutex;

/// Above every other token of [`crate`]'s tasks.
const TOKEN: u64 = u64::MAX;
/// On a player who can fly by the Crown. A login turns the flight itself off.
const TAG: &str = "sky_crown";
/// Players whose client must hear again that they can fly.
static BACK: Mutex<Vec<u128>> = Mutex::new(Vec::new());

/// After a death the player's client forgets the flight, and after a login the server does too.
/// One tick later both listen.
pub fn arrived(host: &mut dyn ServerHost, player: u128) {
    let Some(entity) = host.player(player).map(|p| p.entity()) else { return };
    if host.schedule_entity_task(entity, 1, TOKEN).is_ok() {
        BACK.lock().unwrap().push(player);
    }
}

/// True when the task was one of these.
pub fn resend(host: &mut dyn ServerHost, token: u64) -> bool {
    if token != TOKEN {
        return false;
    }
    let back = std::mem::take(&mut *BACK.lock().unwrap());
    for id in back {
        let Some(player) = host.player(id) else { continue };
        let Some(mut can) = player.abilities(&*host) else { continue };
        let tagged = player.entity().tags(&*host).is_some_and(|tags| tags.iter().any(|tag| tag == TAG));
        if !can.instabuild && !can.invulnerable && (can.may_fly || tagged) {
            can.may_fly = true;
            // A respawned player has no tags.
            player.entity().add_tag(host, TAG);
            player.set_abilities(host, can);
        }
    }
    true
}

/// Lets the player fly, until the next click. [`TAG`] keeps it over a restart.
pub struct Crown;

#[mod_api::horizon_part]
impl ItemPart for Crown {
    fn use_item(&self, host: HostSide, event: &mut UseItemEvent<'_>) -> Option<InteractionResult> {
        if let HostSide::Server(host) = host {
            let player = host.player(event.player)?;
            let mut can = player.abilities(&*host)?;
            // In creative and spectator mode the game decides.
            if can.instabuild || can.invulnerable {
                return Some(InteractionResult::Pass);
            }
            can.may_fly = !can.may_fly;
            can.flying &= can.may_fly;
            player.set_abilities(host, can);
            if can.may_fly {
                player.entity().add_tag(host, TAG);
            } else {
                player.entity().remove_tag(host, TAG);
            }
            let text = if can.may_fly { "You can fly. Jump twice" } else { "Back on your feet" };
            let _ = player.action_bar(host, Text::literal(text));
        }
        Some(InteractionResult::Success)
    }
}
