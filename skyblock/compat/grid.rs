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
        let [_, h] = host.window_size()?;
        let layout = crate::ingredients::layout(self.0, self.1, h as f32 / scale);
        Some(Screen {
            width: layout.width,
            height: layout.height,
            slots: layout.slots,
            inventory_x: layout.inventory_x,
            inventory_y: layout.inventory_y,
            ..Default::default()
        })
    }
}
