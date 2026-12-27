//! Blockless menu for one backpack tier. Storage and controls keep their server indices.
use mod_api::{ClientHost, MenuPart, MenuScreenEvent, Screen};

pub(super) struct Grid(pub usize, pub usize, pub std::sync::Arc<crate::Shared>);

#[mod_api::horizon_part]
impl MenuPart for Grid {
    fn menu_transfer(
        &self,
        host: &mut dyn mod_api::ServerHost,
        event: &mut mod_api::MenuTransferEvent<'_>,
    ) -> Option<mod_api::RecipeTransferResult> {
        let result = crate::transfer::fill(&self.2, host, event);
        if !event.dry_run {
            use mod_api::RecipeTransferResult::*;
            let message = match result {
                Missing => "Put the missing ingredients in the backpack",
                NoRoom => "Clear the crafting grid or make room in the backpack",
                NotIntoMenu => "Install a Crafting Upgrade or place this recipe manually",
                _ => return Some(result),
            };
            crate::places::message(host, event.player, message);
        }
        Some(result)
    }

    fn menu_screen(&self, host: &dyn ClientHost, _: &mut MenuScreenEvent<'_>) -> Option<Screen> {
        let scale = host.gui_scale()?.max(1) as f32;
        let [w, h] = host.window_size()?;
        let (w, h) = (w as f32 / scale, h as f32 / scale);
        let Grid(capacity, columns, _) = *self;
        // Leave the bottom four rows for the player, with a separate strip for upgrades.
        let rows = capacity.div_ceil(columns);
        let pitch = 18_f32.min(((w - 14.) / columns as f32).floor());
        let width = 14. + pitch * columns as f32;
        let start = (width - 162.) * 0.5 + 1.;
        let mut slots = Vec::with_capacity(capacity + 9);
        let compact = columns >= 12 && 131. + rows as f32 * 18. > h;
        let spacing = if compact {
            ((h - 112.) / rows as f32).floor().clamp(16., 18.)
        } else {
            18.
        };
        let controls = 18. + rows as f32 * spacing;
        for i in 0..capacity {
            slots.push(Some([
                8. + (i % columns) as f32 * pitch,
                18. + (i / columns) as f32 * spacing,
            ]));
        }
        let inventory_y = controls + if compact { 13. } else { 32. };
        for i in 0..9 {
            slots.push(Some(if compact {
                [
                    width - 60. + (i % 3) as f32 * 18.,
                    inventory_y + (i / 3) as f32 * 18.,
                ]
            } else {
                [start + i as f32 * 18., controls + 1.]
            }));
        }
        Some(Screen {
            width,
            height: inventory_y + 81.,
            slots,
            inventory_x: if compact { 8. } else { start },
            inventory_y,
            ..Default::default()
        })
    }
}
