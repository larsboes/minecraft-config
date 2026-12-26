//! Steady Scroll: one hotbar slot per wheel turn. macOS can send many small scroll events for one
//! turn, and the game counts each of them. This mod steps at most once per pause.
//! Client only. It runs when the wheel moves over the hotbar, never on a tick or a frame.
use mod_api::{
    ClientHost, Flow, Hooks, MouseScrollingEvent, Registrar, RegistrationContext, SettingSpec,
};
use std::sync::Mutex;

const PAUSE: f64 = 90.0;
const SLOTS: i32 = 9;
/// The Shift bit of the event's modifiers.
const SHIFT: u32 = 1;

#[derive(Default)]
struct Mod {
    last: Mutex<Option<Step>>,
}

/// The last hotbar step: when, in milliseconds on the game's clock, and which way.
#[derive(Clone, Copy, Debug, PartialEq)]
struct Step {
    at: u64,
    up: bool,
}

fn pause() -> SettingSpec {
    SettingSpec::range("pause", "steady_scroll.setting.pause", 0.0, 300.0, 10.0, PAUSE)
        .tooltip("steady_scroll.setting.pause.tooltip")
}

/// Whether the wheel turned up. Holding Shift makes macOS report the turn sideways, with the same
/// sign. A real sideways turn, without Shift, counts the other way, as in vanilla.
fn direction([x, y]: [f64; 2], shift: bool) -> Option<bool> {
    let turn = match (y == 0.0, shift) {
        (false, _) => y,
        (true, true) => x,
        (true, false) => -x,
    };
    (turn != 0.0).then_some(turn > 0.0)
}

/// A turn the other way counts at once. More of the same waits for the pause.
fn due(last: Option<Step>, now: Step, pause: u64) -> bool {
    last.is_none_or(|last| last.up != now.up || now.at.saturating_sub(last.at) >= pause)
}

fn next(slot: u8, up: bool) -> u8 {
    let step = if up { -1 } else { 1 };
    (i32::from(slot) + step).rem_euclid(SLOTS) as u8
}

#[mod_api::horizon_mod]
impl Hooks for Mod {
    fn register(&self, r: &mut dyn Registrar, _: &RegistrationContext) {
        r.register_setting(pause()).expect("a valid setting");
    }

    // After the mods that use the wheel for something else, such as Zoom. They cancel it first.
    #[listener(priority = -100)]
    fn mouse_scrolling(&self, host: &mut dyn ClientHost, event: &mut MouseScrollingEvent) -> Flow {
        let pause = host.setting_f64("pause").unwrap_or(PAUSE) as u64;
        let (Some(up), Some(slot)) = (direction(event.scroll, event.modifiers & SHIFT != 0), host.local_selected_slot()) else {
            return Flow::Continue;
        };
        if pause == 0 {
            return Flow::Continue;
        }
        let now = Step { at: host.millis(), up };
        let mut last = self.last.lock().unwrap();
        let step = due(*last, now, pause);
        // Refused for a spectator, whose wheel sets the flying speed.
        if host.select_hotbar_slot(if step { next(slot, up) } else { slot }).is_err() {
            *last = None;
            return Flow::Continue;
        }
        if step {
            *last = Some(now);
        }
        Flow::Cancel
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The slot after wheel events at these times, each (milliseconds, up).
    fn turn(events: &[(u64, bool)]) -> u8 {
        let (mut slot, mut last) = (4, None);
        for &(at, up) in events {
            let now = Step { at, up };
            if due(last, now, 90) {
                slot = next(slot, up);
                last = Some(now);
            }
        }
        slot
    }

    #[test]
    fn the_setting_is_one_the_game_takes() {
        assert_eq!(pause().check(), Ok(()));
    }

    #[test]
    fn a_burst_is_one_step() {
        let burst: Vec<_> = (0..10).map(|i| (1000 + i * 8, false)).collect();
        assert_eq!(turn(&burst), 5);
    }

    #[test]
    fn slow_turns_and_turning_back_each_count() {
        assert_eq!(turn(&[(1000, false), (1100, false), (1200, false)]), 7);
        assert_eq!(turn(&[(1000, false), (1010, true)]), 4);
    }

    #[test]
    fn the_hotbar_wraps_and_shift_keeps_the_direction() {
        assert_eq!((next(0, true), next(8, false)), (8, 0));
        assert_eq!(direction([1.0, 0.0], true), direction([0.0, 1.0], true));
        assert_eq!(direction([1.0, 0.0], false), Some(false));
        assert_eq!(direction([0.0, 0.0], false), None);
    }
}
