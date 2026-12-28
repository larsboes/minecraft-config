//! The backpack's screen for one tier. The server owns the slots. This lays them out, draws the unused
//! places and tells the client which slots take what, so that it predicts each click correctly.
use crate::ingredients::{BENCH, CLEAR, CONTROLS, Layout, MARK, OUT, layout};
use mod_api::{ClientHost, Host, ItemStack, MenuContainer, MenuPart, MenuScreenEvent, Screen};

pub(super) struct Grid {
    pub slots: usize,
    pub columns: usize,
    pub upgrades: usize,
    pub shared: std::sync::Arc<crate::Shared>,
}

/// What the hidden mark says about the open view.
enum Shows {
    Storage,
    Crafting,
    Filters(usize),
}

impl Grid {
    fn shows(&self, host: &dyn Host, mark: Option<&ItemStack>) -> Shows {
        match mark {
            None => Shows::Storage,
            Some(m) if m.item().id(host) == "minecraft:book" => Shows::Filters(m.count() as usize),
            Some(_) => Shows::Crafting,
        }
    }

    fn mark(&self) -> usize {
        self.slots + CONTROLS + MARK
    }

    fn open(&self, host: &dyn ClientHost) -> Option<(Layout, Shows)> {
        let scale = host.gui_scale()?.max(1) as f32;
        let [_, h] = host.window_size()?;
        let menu = host.screen_menu()?;
        let mark = menu.slot(host, self.mark())?;
        Some((layout(self.slots, self.columns, self.upgrades, h as f32 / scale), self.shows(host, mark.as_ref())))
    }

    /// The words of an upgrade's page, and how far it is, in the place of the storage below the filter slots.
    fn page(&self, host: &dyn ClientHost, draw: &mut dyn mod_api::DrawContext, [x, y]: [f32; 2], layout: &Layout, filters: usize) {
        let Some(mark) = host.screen_menu().and_then(|menu| menu.slot(host, self.mark())).flatten() else { return };
        let data = crate::contents::custom_data(&mark);
        let words = crate::contents::get_str(&data, "sky_words").unwrap_or_default();
        let Some([_, top]) = layout.slots[..self.slots].get(filters.div_ceil(self.columns) * self.columns).copied().flatten() else { return };
        let bottom = layout.inventory_y - 13.;
        draw.fill([x + 7., y + top - 1., layout.width - 14., bottom - top + 1.], 0xFFC6_C6C6);
        let mut at = top + 1.;
        for line in words.lines() {
            if at + 8. > bottom {
                break;
            }
            let (line, color) = line.strip_prefix('!').map_or((line, 0xFF40_4040), |line| (line, 0xFFA0_2010));
            let left = x + (layout.width - draw.text_width(line)) / 2.;
            draw.text(line, [left.floor(), y + at], color, false);
            at += 10.;
        }
        if let Some(percent) = crate::contents::get_int(&data, "sky_bar") {
            let (left, below) = (x + layout.width / 2. - 50., y + (at + 1.).min(bottom - 3.));
            draw.fill([left, below, 100., 3.], 0xFF8B_8B8B);
            draw.fill([left, below, percent.clamp(0, 100) as f32, 3.], 0xFFE0_7A10);
        }
    }

    /// Whether the open view uses menu slot `i`.
    fn used(&self, shows: &Shows, i: usize) -> bool {
        match (i.checked_sub(self.slots), shows) {
            (None, Shows::Filters(n)) => i < *n,
            (None, _) => true,
            (Some(n), Shows::Storage) => n < CONTROLS,
            _ => true,
        }
    }
}

#[mod_api::horizon_part]
impl MenuPart for Grid {
    fn menu_transfer(
        &self,
        host: &mut dyn mod_api::ServerHost,
        event: &mut mod_api::MenuTransferEvent<'_>,
    ) -> Option<mod_api::RecipeTransferResult> {
        let result = crate::transfer::fill(&self.shared, host, event);
        if !event.dry_run {
            use mod_api::RecipeTransferResult::*;
            let message = match result {
                Missing => "You don't have all the ingredients",
                NoRoom => "Make room in the backpack for what is in the grid",
                NotIntoMenu => "Install a Crafting Upgrade or place this recipe by hand",
                _ => return Some(result),
            };
            crate::places::message(host, event.player, message);
        }
        Some(result)
    }

    fn menu_screen(&self, host: &dyn ClientHost, _: &mut MenuScreenEvent<'_>) -> Option<Screen> {
        let scale = host.gui_scale()?.max(1) as f32;
        let [_, h] = host.window_size()?;
        let layout = layout(self.slots, self.columns, self.upgrades, h as f32 / scale);
        Some(Screen {
            width: layout.width,
            height: layout.height,
            slots: layout.slots,
            inventory_x: layout.inventory_x,
            inventory_y: layout.inventory_y,
            ..Default::default()
        })
    }

    fn menu_screen_draw(&self, host: &dyn ClientHost, event: &mut mod_api::MenuScreenDrawEvent<'_>) {
        let Some((layout, shows)) = self.open(host) else { return };
        let [x, y] = event.origin;
        for (i, at) in layout.slots.iter().enumerate() {
            if let Some([sx, sy]) = at
                && !self.used(&shows, i)
            {
                event.draw.fill([x + sx - 1., y + sy - 1., 18., 18.], 0xB0C6_C6C6);
            }
        }
        if let Shows::Filters(n) = shows {
            self.page(host, event.draw, [x, y], &layout, n);
        }
        if matches!(shows, Shows::Crafting) {
            let at = [x + layout.width - 60. + 17., y + layout.inventory_y + 58., 18., 16.];
            event.draw.sprite("minecraft:container/furnace/burn_progress", [0., 0., 24., 16.], at, None);
        }
    }

    fn menu_screen_tooltip(&self, host: &dyn ClientHost, event: &mut mod_api::MenuScreenTooltipEvent<'_>) {
        let Some((layout, shows)) = self.open(host) else { return };
        let [x, y] = event.at;
        let over = layout.slots.iter().position(|at| at.is_some_and(|[a, b]| (a - 1. ..a + 17.).contains(&x) && (b - 1. ..b + 17.).contains(&y)));
        let Some(i) = over else { return };
        let filled = host.screen_menu().and_then(|menu| menu.slot(host, i)).flatten().is_some();
        let line = match (&shows, i.checked_sub(self.slots)) {
            (Shows::Filters(n), None) if i < *n && !filled => "Shift-click an item below to add it",
            (Shows::Storage | Shows::Crafting, Some(1..CONTROLS)) => "Upgrade slot",
            (Shows::Storage, Some(CONTROLS..)) => "Needs a Crafting Upgrade",
            _ => return,
        };
        event.lines.push(line.to_string());
    }

    fn menu_slot_rules(&self, host: &dyn Host, event: &mut mod_api::MenuSlotRulesEvent<'_>) {
        if event.container != MenuContainer::Main {
            return;
        }
        let shows = self.shows(host, event.context.slot(MenuContainer::Main, self.mark()));
        event.may_place = match (&shows, event.slot.checked_sub(self.slots)) {
            (Shows::Filters(_), _) => false,
            (_, None) => crate::menu::may_store(host, &crate::storage_items::BACKPACKS[0], event.stack),
            (_, Some(n @ 1..CONTROLS)) => n <= self.upgrades && crate::upgrades::of(host, event.stack).is_some(),
            (Shows::Crafting, Some(n)) => (CONTROLS..CONTROLS + 9).contains(&n),
            _ => false,
        };
        if (self.slots + 1..self.slots + CONTROLS).contains(&event.slot) {
            event.max_stack = 1;
        }
    }

    fn menu_slot_pickup(&self, host: &dyn Host, event: &mut mod_api::MenuSlotPickupEvent<'_>) {
        if event.container != MenuContainer::Main {
            return;
        }
        let shows = self.shows(host, event.context.slot(MenuContainer::Main, self.mark()));
        let button = [0, CONTROLS + CLEAR, CONTROLS + MARK].map(|n| self.slots + n).contains(&event.slot);
        event.may_pickup &= !button && !matches!(shows, Shows::Filters(_));
    }
}

const _: () = assert!(OUT + 1 == BENCH);
