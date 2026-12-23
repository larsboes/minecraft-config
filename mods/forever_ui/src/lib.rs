//! Forever UI: smaller items in both hands, and two buttons in the survival inventory that open
//! the sack and the quest book. Client only: the sack opens through the sacks datapack's own
//! trigger, the quest book is the vanilla advancements screen.
use mod_api::{
    ClientHost, ClientTickPreEvent, DrawContext, Flow, Hand, Hooks, Identifier, ItemKey, Registrar,
    RegistrationContext, RenderHandEvent, ScreenMouseButtonPressedPreEvent, ScreenOpening, ScreenOpeningEvent,
    ScreenRenderForegroundEvent, ScreenRenderPostEvent, ScreenTarget, ScreenView, SettingSpec,
};
use std::sync::Mutex;

/// The trigger the sack item's own text names. The datapack answers with Sack UI's screen, or
/// with its dialog menu for a player without that mod.
const OPEN_SACK: &str = "/trigger sack.menu";

const ITEM_SIZE: f64 = 60.0;
const ARM_SIZE: f64 = 75.0;
/// The point a hand shrinks towards, in blocks from the eye for the right hand: past the lower
/// corner of the view, so a smaller item also leaves the middle. Vanilla holds items at
/// 0.56, -0.52, -0.72.
const ITEM_ANCHOR: [f32; 3] = [0.75, -0.72, -0.72];
const ARM_ANCHOR: [f32; 3] = [1.0, -1.0, -0.72];

/// The buttons, sized as the recipe book's (20 x 18 at 104, 61 of the inventory panel).
const SIZE: [f32; 2] = [20.0, 18.0];
const BUTTONS: [(Button, [f32; 2], &str, &str); 2] = [
    (Button::Sack, [127.0, 61.0], "bundle", "Sack"),
    (Button::Quests, [149.0, 61.0], "written_book", "Quest Book"),
];

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
enum Button {
    Sack,
    Quests,
}

/// What a click still has to do. A screen opens only once the inventory is closed.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
enum Step {
    #[default]
    Idle,
    Close(Button),
    Open(Button),
    /// The next screen to open is the quest book's stand-in.
    Redirect,
}

#[derive(Default)]
struct Mod {
    step: Mutex<Step>,
}

fn settings() -> [SettingSpec; 3] {
    [
        SettingSpec::range("item_size", "forever_ui.setting.item_size", 30.0, 100.0, 5.0, ITEM_SIZE)
            .tooltip("forever_ui.setting.item_size.tooltip"),
        SettingSpec::range("arm_size", "forever_ui.setting.arm_size", 30.0, 100.0, 5.0, ARM_SIZE)
            .tooltip("forever_ui.setting.arm_size.tooltip"),
        SettingSpec::toggle("buttons", "forever_ui.setting.buttons", true)
            .tooltip("forever_ui.setting.buttons.tooltip"),
    ]
}

/// The offset that keeps `anchor` in place when the hand is scaled about the eye.
fn shrink(anchor: [f32; 3], scale: f32, right: bool) -> [f32; 3] {
    let [x, y, z] = anchor.map(|v| v * (1.0 - scale));
    [if right { x } else { -x }, y, z]
}

fn inside([mx, my]: [f32; 2], [x, y, w, h]: [f32; 4]) -> bool {
    mx >= x && mx < x + w && my >= y && my < y + h
}

fn rect(panel: [f32; 4], at: [f32; 2]) -> [f32; 4] {
    [panel[0] + at[0], panel[1] + at[1], SIZE[0], SIZE[1]]
}

fn button_at(panel: [f32; 4], mouse: [f32; 2]) -> Option<Button> {
    BUTTONS.iter().find(|b| inside(mouse, rect(panel, b.1))).map(|b| b.0)
}

/// The player's own survival inventory. Chests and stations share its id, but have a menu.
fn shown(host: &dyn ClientHost, screen: &ScreenView<'_>) -> bool {
    screen.id == "inventory" && screen.menu.is_none() && host.setting_bool("buttons").unwrap_or(true)
}

fn vanilla(host: &dyn ClientHost, item: &str) -> Option<ItemKey> {
    host.item_key(&Identifier::from_parts("minecraft", item).ok()?)
}

fn button(d: &mut dyn DrawContext, host: &dyn ClientHost, [x, y, w, h]: [f32; 4], item: &str, hover: bool) {
    d.fill([x, y, w, h], if hover { 0xFFFFFFFF } else { 0xFF000000 });
    d.fill([x + 1.0, y + 1.0, w - 2.0, h - 2.0], 0xFFFFFFFF);
    d.fill([x + 2.0, y + 2.0, w - 3.0, h - 3.0], 0xFF555555);
    d.fill([x + 2.0, y + 2.0, w - 4.0, h - 4.0], if hover { 0xFFA0A8D0 } else { 0xFFC6C6C6 });
    if let Some(item) = vanilla(host, item) {
        d.item(item, [x + 2.0, y + 1.0], 16.0);
    }
}

#[mod_api::horizon_mod]
impl Hooks for Mod {
    fn register(&self, r: &mut dyn Registrar, _: &RegistrationContext) {
        for setting in settings() {
            r.register_setting(setting).expect("a valid setting");
        }
    }

    fn render_hand(&self, host: &dyn ClientHost, event: &mut RenderHandEvent<'_, '_>) -> Flow {
        let render = &mut *event.render;
        // A map is held in both hands and read there: it keeps its size.
        if render.stack.is_some_and(|s| vanilla(host, "filled_map") == Some(s.item())) {
            return Flow::Continue;
        }
        let (name, default, anchor) = match render.stack {
            Some(_) => ("item_size", ITEM_SIZE, ITEM_ANCHOR),
            None => ("arm_size", ARM_SIZE, ARM_ANCHOR),
        };
        let scale = (host.setting_f64(name).unwrap_or(default) / 100.0) as f32;
        let offset = shrink(anchor, scale, render.hand == Hand::Main);
        for (value, add) in render.translation.iter_mut().zip(offset) {
            *value += add;
        }
        render.scale *= scale;
        Flow::Continue
    }

    fn screen_render_foreground(&self, host: &dyn ClientHost, event: &mut ScreenRenderForegroundEvent<'_>) {
        if !shown(host, &event.screen) {
            return;
        }
        let over = button_at(event.screen.rect, event.screen.mouse);
        for (id, at, item, _) in BUTTONS {
            button(&mut *event.draw, host, rect(event.screen.rect, at), item, over == Some(id));
        }
    }

    fn screen_render_post(&self, host: &dyn ClientHost, event: &mut ScreenRenderPostEvent<'_>) {
        if !shown(host, &event.screen) {
            return;
        }
        let Some(over) = button_at(event.screen.rect, event.screen.mouse) else { return };
        let Some((.., name)) = BUTTONS.iter().find(|b| b.0 == over) else { return };
        let [x, y] = event.screen.mouse;
        let w = event.draw.text_width(name) + 8.0;
        event.draw.fill([x + 8.0, y - 14.0, w, 14.0], 0xF0100010);
        event.draw.text(name, [x + 12.0, y - 11.0], 0xFFFFFFFF, true);
    }

    fn screen_mouse_button_pressed_pre(
        &self,
        host: &dyn ClientHost,
        event: &mut ScreenMouseButtonPressedPreEvent<'_>,
    ) -> Flow {
        if event.button != 0 || !shown(host, &event.screen) {
            return Flow::Continue;
        }
        let Some(hit) = button_at(event.screen.rect, event.screen.mouse) else { return Flow::Continue };
        *self.step.lock().unwrap() = Step::Close(hit);
        Flow::Cancel
    }

    fn client_tick_pre(&self, host: &mut dyn ClientHost, _: &mut ClientTickPreEvent) {
        // The lock is never held over a host call: opening a screen calls `screen_opening`.
        let step = std::mem::take(&mut *self.step.lock().unwrap());
        match step {
            Step::Idle | Step::Redirect => {}
            Step::Close(button) => {
                if host.close_screen() {
                    *self.step.lock().unwrap() = Step::Open(button);
                }
            }
            Step::Open(Button::Sack) => {
                let _ = host.send_chat(OPEN_SACK);
            }
            Step::Open(Button::Quests) => {
                *self.step.lock().unwrap() = Step::Redirect;
                host.open_inventory();
                *self.step.lock().unwrap() = Step::Idle;
            }
        }
    }

    /// The API opens the inventory but not the advancements: the one stands in for the other.
    fn screen_opening(&self, _: &dyn ClientHost, event: &mut ScreenOpeningEvent<'_>) -> Option<ScreenOpening> {
        if event.new.id == "playing" {
            return None;
        }
        let mut step = self.step.lock().unwrap();
        (*step == Step::Redirect).then(|| {
            *step = Step::Idle;
            ScreenOpening::Vanilla(ScreenTarget::Advancements)
        })
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn every_setting_is_one_the_game_takes() {
        for setting in settings() {
            assert_eq!(setting.check(), Ok(()));
        }
    }

    #[test]
    fn the_anchor_stays_and_full_size_changes_nothing() {
        let offset = shrink(ITEM_ANCHOR, 0.6, true);
        for (o, a) in offset.iter().zip(ITEM_ANCHOR) {
            assert!((a * 0.6 + o - a).abs() < 1e-6);
        }
        assert!(shrink(ITEM_ANCHOR, 1.0, true).iter().all(|v| v.abs() < 1e-6));
        assert_eq!(shrink(ITEM_ANCHOR, 0.5, false)[0], -shrink(ITEM_ANCHOR, 0.5, true)[0]);
    }

    #[test]
    fn buttons_fit_the_panel_and_miss_the_recipe_book_and_each_other() {
        let panel = [10.0, 20.0, 176.0, 166.0];
        assert_eq!(button_at(panel, [10.0 + 104.0 + 19.0, 20.0 + 70.0]), None);
        for (id, at, ..) in BUTTONS {
            let [x, y, w, h] = rect(panel, at);
            assert_eq!(button_at(panel, [x + w / 2.0, y + h / 2.0]), Some(id));
            assert!(at[0] + w <= 170.0 && at[1] + h <= 83.0);
        }
        assert!(BUTTONS[0].1[0] + SIZE[0] <= BUTTONS[1].1[0]);
    }
}
