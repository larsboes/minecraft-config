//! Forever UI: smaller items in both hands, and inventory buttons for the sack, quest book
//! and minecart tickets. Client only: each button sends a trigger, and the datapack that
//! owns it answers with its screen. This works in every game mode, also in Spectator.
use mod_api::{
    ClientHost, ClientTickPreEvent, DrawContext, Flow, Hand, Hooks, Identifier, ItemKey, Registrar,
    RegistrationContext, RenderHandEvent, ScreenMouseButtonPressedPreEvent, ScreenRenderForegroundEvent,
    ScreenRenderPostEvent, ScreenView, SettingSpec,
};
use std::sync::Mutex;

mod sort;

const ITEM_SIZE: f64 = 60.0;
const ARM_SIZE: f64 = 75.0;
/// The point a hand shrinks towards, in blocks from the eye for the right hand: past the lower
/// corner of the view, so a smaller item also leaves the middle. Vanilla holds items at
/// 0.56, -0.52, -0.72.
const ITEM_ANCHOR: [f32; 3] = [0.75, -0.72, -0.72];
const ARM_ANCHOR: [f32; 3] = [1.0, -1.0, -0.72];

const BUTTONS: [Button; 3] = [
    // The sacks pack answers with Sack UI's screen, or with its dialog menu without that mod.
    Button { item: "bundle", name: "Sack", command: "/trigger sack.menu set 1" },
    Button { item: "written_book", name: "Quest Book", command: "/trigger quests set 1" },
    Button { item: "minecart", name: "Tickets", command: "/trigger tickets set 1" },
];

struct Button {
    item: &'static str,
    name: &'static str,
    command: &'static str,
}

/// What a click still has to do, with the command to send. The inventory closes a tick earlier,
/// so that it cannot close the screen that answers.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
enum Step {
    #[default]
    Idle,
    Close(&'static str),
    Send(&'static str),
}

#[derive(Default)]
struct Mod {
    step: Mutex<Step>,
}

fn settings() -> [SettingSpec; 4] {
    [
        SettingSpec::range("item_size", "forever_ui.setting.item_size", 30.0, 100.0, 5.0, ITEM_SIZE)
            .tooltip("forever_ui.setting.item_size.tooltip"),
        SettingSpec::range("arm_size", "forever_ui.setting.arm_size", 30.0, 100.0, 5.0, ARM_SIZE)
            .tooltip("forever_ui.setting.arm_size.tooltip"),
        SettingSpec::toggle("buttons", "forever_ui.setting.buttons", true)
            .tooltip("forever_ui.setting.buttons.tooltip"),
        SettingSpec::toggle("sort", "forever_ui.setting.sort", true)
            .tooltip("forever_ui.setting.sort.tooltip"),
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

/// Each button's box: in a row beside the recipe book, or for the creative inventory, which has
/// no room inside, in a column left of the panel. The status effects are on the right.
fn boxes(panel: [f32; 4], creative: bool) -> [[f32; 4]; BUTTONS.len()] {
    let [x, y, ..] = panel;
    std::array::from_fn(|i| {
        if creative {
            [x - 24.0, y + 4.0 + 22.0 * i as f32, 20.0, 18.0]
        } else {
            // The recipe book ends at 124. The inventory slots start at 83 vertically.
            [x + 125.0 + 15.0 * i as f32, y + 61.0, 15.0, 18.0]
        }
    })
}

/// The boxes on the player's own inventory. Chests and stations share its id, but have a menu.
fn shown(host: &dyn ClientHost, screen: &ScreenView<'_>) -> Option<[[f32; 4]; BUTTONS.len()]> {
    let creative = screen.id == "creative";
    let own = creative || (screen.id == "inventory" && screen.menu.is_none());
    (own && host.setting_bool("buttons").unwrap_or(true)).then(|| boxes(screen.rect, creative))
}

/// The index in [`BUTTONS`] of the button under the mouse.
fn hovered(boxes: &[[f32; 4]], mouse: [f32; 2]) -> Option<usize> {
    boxes.iter().position(|b| inside(mouse, *b))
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
        let size = (w - 2.0).min(h - 2.0);
        d.item(item, [x + (w - size) / 2.0, y + (h - size) / 2.0], size);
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
        let Some(boxes) = shown(host, &event.screen) else { return };
        let over = hovered(&boxes, event.screen.mouse);
        for (i, b) in BUTTONS.iter().enumerate() {
            button(&mut *event.draw, host, boxes[i], b.item, over == Some(i));
        }
    }

    fn screen_render_post(&self, host: &dyn ClientHost, event: &mut ScreenRenderPostEvent<'_>) {
        let Some(boxes) = shown(host, &event.screen) else { return };
        let Some(over) = hovered(&boxes, event.screen.mouse) else { return };
        let name = BUTTONS[over].name;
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
        let hit = shown(host, &event.screen).and_then(|boxes| hovered(&boxes, event.screen.mouse));
        let (0, Some(hit)) = (event.button, hit) else {
            if host.setting_bool("sort").unwrap_or(true) {
                return sort::click(host, event);
            }
            return Flow::Continue;
        };
        *self.step.lock().unwrap() = Step::Close(BUTTONS[hit].command);
        Flow::Cancel
    }

    fn client_tick_pre(&self, host: &mut dyn ClientHost, _: &mut ClientTickPreEvent) {
        sort::tick(host);
        // The lock is never held over a host call, which can call the mod again.
        let step = std::mem::take(&mut *self.step.lock().unwrap());
        match step {
            Step::Idle => {}
            Step::Close(command) => {
                if host.close_screen() {
                    *self.step.lock().unwrap() = Step::Send(command);
                }
            }
            Step::Send(command) => {
                let _ = host.send_chat(command);
            }
        }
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
    fn buttons_miss_the_recipe_book_the_slots_and_each_other() {
        let panel = [10.0, 20.0, 176.0, 166.0];
        let survival = boxes(panel, false);
        assert_eq!(hovered(&survival, [10.0 + 124.0, 20.0 + 70.0]), None);
        assert!(survival.windows(2).all(|pair| pair[0][0] + pair[0][2] <= pair[1][0]));
        let index = hovered(&survival, [10.0 + 162.0, 20.0 + 70.0]).unwrap();
        assert_eq!(BUTTONS[index].command, "/trigger tickets set 1");
        assert!(survival.iter().all(|[x, y, w, h]| x + w <= 10.0 + 170.0 && y + h <= 20.0 + 83.0));
        let creative = boxes([10.0, 20.0, 195.0, 136.0], true);
        assert!(creative.iter().all(|[x, _, w, _]| x + w <= 10.0));
        for set in [survival, creative] {
            for (i, [x, y, w, h]) in set.into_iter().enumerate() {
                assert_eq!(hovered(&set, [x + w / 2.0, y + h / 2.0]), Some(i));
            }
        }
    }
}
