// SPDX-License-Identifier: GPL-3.0-only
//! The storage menu, adapted from Sophisticated Core's Horizon port: what it shows and what a click does.
//! Every slot works as in a plain chest (`clicks`). A backpack keeps its crafting grid beside the inventory.
use super::*;
use crate::clicks::{self, Table};
use crate::fuel::{FUELS, Fuel};
use crate::queue::{self, Mode};
use crate::tiers::{Tier, tier};
use crate::ingredients::{CLEAR, CONTROLS, MARK, OUT};
use mod_api::{HostTransaction, ItemPlace};

const MAIN: std::ops::Range<usize> = 9..36;
const OFFHAND: usize = 40;

#[derive(Clone, Copy, Debug, PartialEq)]
pub(crate) enum Spot {
    Store(usize),
    Upgrade(usize),
    Cell(usize),
    Inv(usize),
    Result,
    Filter(usize),
    /// An installed upgrade while a page is open: a click opens its page.
    Tab(usize),
    Button(Button),
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub(crate) enum Button {
    Sort,
    Page,
    Craft,
    Back,
    Clear,
    List,
    Match,
    /// A switch that only some upgrades have.
    Extra(usize),
    /// Makes the upgrade better, on the spot.
    Better,
}

/// The upgrade slot with the crafting grid.
pub(crate) fn crafting_slot(host: &dyn Host, c: &Contents) -> Option<usize> {
    c.upgrades.iter().position(|up| up.as_ref().and_then(|up| upgrades::of(host, up)).is_some_and(|u| u.kind == Kind::Crafting))
}

/// Where an upgrade's switches are: `n` counts from the chest screen's control row.
fn switch(s: &Session, n: usize) -> usize {
    s.control() + if s.wide { CONTROLS + n - 2 } else { n }
}

/// Where an upgrade's page offers the next tier.
fn offer(s: &Session) -> usize {
    s.control() + if s.wide { CONTROLS + OUT } else { 8 }
}

fn spot(s: &Session, c: &Contents, bench: bool, filters: usize, slot: i32) -> Option<Spot> {
    if let Some(inv) = inventory_slot(s, slot) {
        return Some(Spot::Inv(inv as usize));
    }
    let i = usize::try_from(slot).ok()?;
    let base = s.control();
    match s.view {
        View::Main { page } if i < base => Some(page * s.page_size() + i).filter(|i| *i < s.slots).map(Spot::Store),
        View::Main { .. } => match i - base {
            0 => Some(Spot::Button(Button::Sort)),
            n if n <= c.upgrades.len() => Some(Spot::Upgrade(n - 1)),
            8 if s.pages() > 1 => Some(Spot::Button(Button::Page)),
            8 if bench && !s.wide => Some(Spot::Button(Button::Craft)),
            n if s.wide && bench && n >= CONTROLS => match n - CONTROLS {
                k @ 0..9 => Some(Spot::Cell(k)),
                CLEAR => Some(Spot::Button(Button::Clear)),
                OUT => Some(Spot::Result),
                _ => None,
            },
            _ => None,
        },
        View::Crafting { .. } => match GRID.iter().position(|g| *g == i) {
            Some(k) => Some(Spot::Cell(k)),
            None if i == RESULT => Some(Spot::Result),
            None if i == base => Some(Spot::Button(Button::Back)),
            None if i == base + 8 => Some(Spot::Button(Button::Clear)),
            None => None,
        },
        View::Settings { .. } if i < filters => Some(Spot::Filter(i)),
        View::Settings { .. } if i == base => Some(Spot::Button(Button::Back)),
        View::Settings { .. } if i == offer(s) => Some(Spot::Button(Button::Better)),
        View::Settings { .. } if s.wide && (1..CONTROLS).contains(&(i - base)) => Some(i - base - 1).filter(|j| *j < c.upgrades.len()).map(Spot::Tab),
        View::Settings { .. } => (2..8).find(|n| i == switch(s, *n)).map(|n| {
            Spot::Button(match n {
                2 => Button::List,
                3 => Button::Match,
                n => Button::Extra(n - 4),
            })
        }),
    }
}

/// One click in progress, on copies of everything that it can change.
struct Desk<'a> {
    host: &'a dyn ServerHost,
    s: &'a Session,
    c: Contents,
    bench: Option<usize>,
    cells: Vec<Option<ItemStack>>,
    inv: Vec<Option<ItemStack>>,
    hand: Option<ItemStack>,
    drops: Vec<ItemStack>,
    multiplier: f64,
}

impl Table for Desk<'_> {
    type At = Spot;
    type Stack = ItemStack;
    fn get(&self, at: Spot) -> Option<ItemStack> {
        match at {
            Spot::Store(i) => self.c.slots.get(i).cloned().flatten(),
            Spot::Upgrade(j) => self.c.upgrades.get(j).cloned().flatten(),
            Spot::Cell(k) => self.cells[k].clone(),
            Spot::Inv(i) => self.inv[i].clone(),
            _ => None,
        }
    }
    fn set(&mut self, at: Spot, stack: Option<ItemStack>) {
        match at {
            Spot::Store(i) => self.c.slots[i] = stack,
            Spot::Upgrade(j) => self.c.upgrades[j] = stack,
            Spot::Cell(k) => self.cells[k] = stack,
            Spot::Inv(i) => self.inv[i] = stack,
            _ => {}
        }
    }
    fn room(&self, at: Spot, stack: &ItemStack) -> u32 {
        match at {
            Spot::Store(_) if may_store(self.host, self.s.kind, stack) => upgrades::limit(self.host, stack, self.multiplier),
            Spot::Upgrade(j) => {
                let mut free = self.c.clone();
                free.upgrades[j] = None;
                u32::from(may_add_upgrade(self.host, self.s.kind, &free, j, stack).is_ok())
            }
            Spot::Cell(_) if self.bench.is_some() => self.max(stack),
            Spot::Inv(i) if self.s.loc != Loc::Inv(i as u32) => self.max(stack),
            _ => 0,
        }
    }
    fn gives(&self, at: Spot) -> bool {
        match at {
            Spot::Upgrade(j) if may_remove_upgrade(self.host, self.s.kind, &self.c, j).is_err() => false,
            Spot::Inv(i) => self.s.loc != Loc::Inv(i as u32),
            _ => !self.get(at).as_ref().is_some_and(contents::is_unknown),
        }
    }
    fn hand(&self) -> Option<ItemStack> {
        self.hand.clone()
    }
    fn set_hand(&mut self, stack: Option<ItemStack>) {
        self.hand = stack;
    }
    fn max(&self, stack: &ItemStack) -> u32 {
        self.host.max_stack_size(stack.item()).unwrap_or(64).max(1)
    }
    fn count(stack: &ItemStack) -> u32 {
        stack.count()
    }
    fn with(stack: &ItemStack, count: u32) -> Option<ItemStack> {
        contents::with_count(stack, count)
    }
    fn same(a: &ItemStack, b: &ItemStack) -> bool {
        contents::same(a, b)
    }
}

impl Desk<'_> {
    fn stores(&self) -> Vec<Spot> {
        (0..self.c.slots.len()).map(Spot::Store).collect()
    }

    /// The order of a plain chest: hotbar from the right, then the main rows from the end.
    fn inventory(&self) -> Vec<Spot> {
        (0..9).rev().chain(MAIN.rev()).map(Spot::Inv).collect()
    }

    /// Into the storage, then the inventory. What fits nowhere falls to the ground.
    fn put_away(&mut self, stack: ItemStack) {
        let to = [self.stores(), self.inventory()].concat();
        let went = clicks::fill(self, &stack, stack.count(), &to);
        self.drops.extend(contents::with_count(&stack, stack.count() - went));
    }

    fn result(&self) -> Option<ItemStack> {
        self.bench?;
        craft_result(self.host, self.s, &self.cells).map(|m| m.output)
    }

    /// Uses one of each ingredient and refills the emptied cells from the storage, then from the inventory:
    /// a complete set or nothing.
    /// A partial refill can turn leftover iron into a different recipe.
    fn craft(&mut self) {
        let Some(found) = craft_result(self.host, self.s, &self.cells) else { return };
        let before = self.cells.clone();
        for k in 0..9 {
            self.cells[k] = self.cells[k].take().and_then(|st| st.shrink(1));
            if let Some(Some(rest)) = found.remainders.get(k) {
                if self.cells[k].is_none() {
                    self.cells[k] = Some(rest.clone());
                } else {
                    self.put_away(rest.clone());
                }
            }
        }
        let (stock, own, left) = (self.c.slots.clone(), self.inv.clone(), self.cells.clone());
        // The main rows and the hotbar. The open backpack itself is never an ingredient.
        let bag = if let Loc::Inv(i) = self.s.loc { self.inv.get_mut(i as usize).and_then(Option::take) } else { None };
        for (cell, was) in self.cells.iter_mut().zip(&before) {
            if let (None, Some(was)) = (&cell, was)
                && (contents::extract(&mut self.c.slots, was, 1) == 1 || contents::extract(&mut self.inv[..36], was, 1) == 1)
            {
                *cell = contents::with_count(was, 1);
            }
        }
        if let (Loc::Inv(i), Some(bag)) = (&self.s.loc, bag) {
            self.inv[*i as usize] = Some(bag);
        }
        if self.cells.iter().zip(&before).any(|(now, was)| now.is_none() && was.is_some()) {
            (self.c.slots, self.inv, self.cells) = (stock, own, left);
        }
    }

    /// One craft onto the cursor.
    fn take_result(&mut self) {
        let Some(out) = self.result() else { return };
        let held = self.hand.as_ref().map_or(0, ItemStack::count);
        if self.hand.as_ref().is_none_or(|h| contents::same(h, &out)) && held + out.count() <= self.max(&out) {
            self.craft();
            self.hand = contents::with_count(&out, held + out.count());
        }
    }

    /// Crafts into the inventory: a full stack, or as often as the ingredients in the grid allow.
    fn take_results(&mut self) -> Option<&'static str> {
        let first = self.result()?;
        let sets = self.cells.iter().flatten().map(ItemStack::count).min().unwrap_or(1);
        let to = self.inventory();
        for n in 0..sets.max(self.max(&first) / first.count()).max(1) {
            let Some(out) = self.result().filter(|o| contents::same(o, &first)) else { break };
            let was = (self.inv.clone(), self.c.clone(), self.cells.clone(), self.drops.clone());
            self.craft();
            if clicks::fill(self, &out, out.count(), &to) < out.count() {
                (self.inv, self.c, self.cells, self.drops) = was;
                return (n == 0).then_some("Your inventory is full");
            }
        }
        None
    }

    fn shift(&mut self, at: Spot) -> Option<&'static str> {
        let stack = self.get(at)?;
        if contents::is_unknown(&stack) {
            return Some(UNKNOWN_MSG);
        }
        if !self.gives(at) {
            return self.why_kept(at);
        }
        let to = match at {
            Spot::Inv(_) if matches!(self.s.view, View::Crafting { .. }) => (0..9).map(Spot::Cell).collect(),
            Spot::Inv(_) => {
                if upgrades::of(self.host, &stack).is_some()
                    && let Some(j) = (0..self.c.upgrades.len()).find(|j| self.c.upgrades[*j].is_none())
                {
                    return match may_add_upgrade(self.host, self.s.kind, &self.c, j, &stack) {
                        Ok(()) => {
                            clicks::send(self, at, &[Spot::Upgrade(j)]);
                            None
                        }
                        Err(e) => Some(e),
                    };
                }
                if !may_store(self.host, self.s.kind, &stack) {
                    return Some("That can't go in here");
                }
                self.stores()
            }
            Spot::Cell(_) => [self.stores(), self.inventory()].concat(),
            _ => self.inventory(),
        };
        let full = if matches!(at, Spot::Inv(_)) { "It's full" } else { "Your inventory is full" };
        (clicks::send(self, at, &to) == 0).then_some(full)
    }

    fn why_kept(&self, at: Spot) -> Option<&'static str> {
        match at {
            Spot::Upgrade(j) => may_remove_upgrade(self.host, self.s.kind, &self.c, j).err(),
            Spot::Inv(_) => Some("This is the open backpack"),
            _ => Some(UNKNOWN_MSG),
        }
    }

    /// Why the cursor's stack can't go to `at`.
    fn why_refused(&self, at: Spot) -> Option<&'static str> {
        let hand = self.hand.as_ref()?;
        match at {
            _ if self.get(at).is_some() && !self.gives(at) => self.why_kept(at),
            Spot::Store(_) if !may_store(self.host, self.s.kind, hand) => Some("That can't go in here"),
            Spot::Upgrade(j) if self.c.upgrades[j].is_none() => may_add_upgrade(self.host, self.s.kind, &self.c, j, hand).err(),
            _ => None,
        }
    }

    fn press(&mut self, button: Button, right: bool) -> Option<View> {
        match (button, &self.s.view) {
            (Button::Sort, _) => sort(self.host, self.s.kind, &mut self.c),
            (Button::Page, View::Main { page }) => {
                let n = self.s.pages();
                return Some(View::Main { page: (page + if right { n - 1 } else { 1 }) % n });
            }
            (Button::Craft, _) => return self.bench.map(|slot| View::Crafting { slot }),
            (Button::Back, _) => return Some(View::Main { page: 0 }),
            (Button::Clear, _) => {
                for k in 0..9 {
                    let to = [self.stores(), self.inventory()].concat();
                    clicks::send(self, Spot::Cell(k), &to);
                }
            }
            (_, View::Settings { slot }) => {
                let up = self.c.upgrades[*slot].as_mut()?;
                let u = upgrades::of(self.host, up)?;
                match (button, u.kind) {
                    (Button::List, Kind::Smelting(..)) => {
                        let listed = upgrades::filters(self.host, up, u.filters).iter().any(Option::is_some);
                        let next = crate::smelting::mode(up, &u, listed).next(listed);
                        crate::smelting::set_mode(up, next);
                    }
                    (Button::List, kind) if kind != Kind::Refill => {
                        let on = !upgrades::allow_list(up, &u);
                        upgrades::set_flag(up, "isAllowList", on);
                    }
                    (Button::Match, kind) if kind != Kind::Refill => {
                        let by = if upgrades::match_mod(up) { "item" } else { "mod" };
                        upgrades::set_str(up, "primaryMatch", by);
                    }
                    (Button::Extra(0), Kind::Void) => toggle(up, "shouldVoidOverflow", false),
                    (Button::Extra(0), Kind::Magnet) => toggle(up, "pickupItems", true),
                    (Button::Extra(1), Kind::Magnet) => toggle(up, "pickupXp", true),
                    (Button::Extra(n), Kind::Smelting(..)) => {
                        if let Some(fuel) = FUELS.get(n) {
                            toggle(up, fuel.key, fuel.on);
                        }
                    }
                    _ => {}
                }
            }
            _ => {}
        }
        None
    }

    /// The page of upgrade `j`, if it has one.
    fn page(&self, j: usize) -> Option<View> {
        let u = upgrades::of(self.host, self.c.upgrades.get(j)?.as_ref()?)?;
        match u.kind {
            Kind::Crafting if !self.s.wide => Some(View::Crafting { slot: j }),
            // The grid is beside the storage.
            Kind::Crafting => Some(View::Main { page: 0 }),
            _ => (u.filters > 0).then_some(View::Settings { slot: j }),
        }
    }

    /// Pays for the next tier from the storage, then the inventory. The upgrade keeps its settings.
    fn better(&mut self) -> Result<&'static str, &'static str> {
        let View::Settings { slot } = self.s.view else { return Err("") };
        let up = self.c.upgrades[slot].clone().ok_or("")?;
        let tier = tier(&contents::item_id(self.host, &up)).ok_or("There is no better one")?;
        if tier.cost.iter().any(|(id, need)| held(self.host, id, &self.c.slots, &self.inv) < *need) {
            return Err("You don't have all the ingredients");
        }
        for (id, need) in tier.cost {
            let mut left = *need;
            for place in self.c.slots.iter_mut().chain(self.inv.iter_mut().take(MAIN.end)) {
                let Some(stack) = place.as_ref().filter(|stack| pays(self.host, id, stack)) else { continue };
                let used = left.min(stack.count());
                left -= used;
                *place = contents::with_count(stack, stack.count() - used);
            }
        }
        let mut new = item(self.host, tier.to).ok_or("")?;
        contents::set_custom_data(&mut new, contents::custom_data(&up));
        self.c.upgrades[slot] = Some(new);
        Ok(tier.to)
    }

    /// In a queue, a held item goes to the clicked place, an empty left click cooks that item next and a right click takes it off.
    /// None when the upgrade has no queue.
    fn enqueue(&mut self, at: Option<usize>, stack: Option<ItemStack>, remove: bool) -> Option<Option<&'static str>> {
        let View::Settings { slot } = self.s.view else { return None };
        let up = self.c.upgrades[slot].as_mut()?;
        let u = upgrades::of(self.host, up).filter(|u| matches!(u.kind, Kind::Smelting(..)))?;
        let mut list: Vec<Entry> = upgrades::filters(self.host, up, u.filters).into_iter().flatten().map(Entry).collect();
        let mode = crate::smelting::mode(up, &u, !list.is_empty());
        let before = list.len();
        match stack.and_then(|stack| contents::with_count(&stack, 1)) {
            // Shift-click cooks a listed item next, and adds a new one at the end.
            Some(one) => {
                let one = Entry(one);
                let place = at.unwrap_or(if list.contains(&one) { 0 } else { before });
                if !queue::put(&mut list, place, one, u.filters) {
                    return Some(Some("The list is full"));
                }
            }
            None => {
                let at = at.filter(|at| *at < before)?;
                let one = list.remove(at);
                if !remove {
                    list.insert(0, one);
                }
            }
        }
        if before == 0 {
            crate::smelting::set_mode(up, mode);
        }
        let mut slots: Vec<Option<ItemStack>> = list.into_iter().map(|x| Some(x.0)).collect();
        slots.resize(u.filters, None);
        upgrades::set_filters(self.host, up, &slots);
        Some(None)
    }

    /// A filter slot copies the item and never keeps it. An empty cursor clears the slot.
    fn filter(&mut self, at: Option<usize>, stack: Option<ItemStack>) -> Option<&'static str> {
        let View::Settings { slot } = self.s.view else { return None };
        let up = self.c.upgrades[slot].as_mut()?;
        let u = upgrades::of(self.host, up)?;
        let mut f = upgrades::filters(self.host, up, u.filters);
        if let Some(stack) = &stack
            && f.iter().flatten().any(|x| x.same_item(stack))
        {
            return Some("Already in the filter");
        }
        let Some(at) = at.or_else(|| f.iter().position(Option::is_none)) else { return Some("The filter is full") };
        f[at] = stack.and_then(|s| contents::with_count(&s, 1));
        upgrades::set_filters(self.host, up, &f);
        None
    }
}

/// An item of a queue. Two stacks of one item are the same entry.
struct Entry(ItemStack);

impl PartialEq for Entry {
    fn eq(&self, other: &Self) -> bool {
        self.0.same_item(&other.0)
    }
}

/// Whether a stack can pay for `id`. One that carries data of its own is never used up.
fn pays(host: &dyn Host, id: &str, stack: &ItemStack) -> bool {
    item(host, id).is_some_and(|plain| Desk::same(&plain, stack))
}

/// How many of an item the storage and the inventory hold.
fn held(host: &dyn Host, id: &str, slots: &[Option<ItemStack>], inv: &[Option<ItemStack>]) -> u32 {
    slots.iter().chain(inv.iter().take(MAIN.end)).flatten().filter(|stack| pays(host, id, stack)).map(ItemStack::count).sum()
}

fn toggle(up: &mut ItemStack, key: &str, default: bool) {
    let on = !upgrades::flag(up, key, default);
    upgrades::set_flag(up, key, on);
}

/// A click in the session's menu. It saves what changed itself, so the caller only shows the menu again.
pub fn click(host: &mut dyn ServerHost, uuid: u128, s: &mut Session, c: &Contents, ev: &MenuClickedEvent) -> (Outcome, Option<&'static str>) {
    let Some(player) = host.player(uuid) else { return (Outcome::Close, None) };
    let Some(menu) = player.container_menu(&*host) else { return (Outcome::Close, None) };
    // A drag arrives as start, one click for each slot, and end. The button's low bits name the step.
    let (step, kind) = (ev.button & 3, ev.button >> 2 & 3);
    match (ev.mode, step) {
        (5, 0) => {
            s.drag = Some((kind, Vec::new()));
            return (Outcome::Wait, None);
        }
        (5, 1) => {
            if let Some((k, over)) = &mut s.drag
                && *k == kind
            {
                over.push(ev.slot);
            }
            return (Outcome::Wait, None);
        }
        _ => {}
    }
    let drag = s.drag.take();
    // A hand that moves a little during a click makes a drag over one slot.
    let (mode, button, slot) = match &drag {
        Some((kind @ 0..=1, over)) if ev.mode == 5 && over.len() == 1 => (0, *kind, over[0]),
        _ => (ev.mode, ev.button, ev.slot),
    };
    let creative = player.is_creative(&*host) == Some(true);
    render_for(uuid);
    let cursor = menu.cursor();
    let hand = cursor.stack(host);
    let inv = places::inventory(host, player);
    let bench = crafting_slot(&*host, c);
    let cells = bench.and_then(|j| c.upgrades[j].as_ref()).map_or_else(|| vec![None; 9], |up| upgrades::grid(&*host, up));
    let filters = match s.view {
        View::Settings { slot } => c.upgrades.get(slot).cloned().flatten().and_then(|up| upgrades::of(&*host, &up)).map_or(0, |u| u.filters),
        _ => 0,
    };
    let at = spot(s, c, bench.is_some(), filters, slot);
    let multiplier = upgrades::multiplier(&*host, s.kind, &c.upgrades);
    let mut d = Desk { host: &*host, s, c: c.clone(), bench, cells: cells.clone(), inv: inv.clone(), hand: hand.clone(), drops: Vec::new(), multiplier };
    let right = button == 1;
    let mut view = None;
    let mut message = None;
    let mut made = None;
    match (mode, at) {
        (0, None) if slot < 0 => {
            if let Some(held) = d.hand.take() {
                let n = if right { 1 } else { held.count() };
                d.hand = contents::with_count(&held, held.count() - n);
                d.drops.extend(contents::with_count(&held, n));
            }
        }
        (0 | 1, Some(Spot::Button(Button::Better))) => match d.better() {
            Ok(id) => made = Some(id),
            Err(why) => message = Some(why).filter(|why| !why.is_empty()),
        },
        (0 | 1, Some(Spot::Tab(j))) => view = d.page(j),
        (0 | 1, Some(Spot::Button(button))) => view = d.press(button, right),
        (0, Some(Spot::Filter(i))) => message = d.enqueue(Some(i), d.hand.clone(), right).unwrap_or_else(|| d.filter(Some(i), d.hand.clone())),
        (0, Some(Spot::Result)) => d.take_result(),
        (0, Some(Spot::Upgrade(j))) if right && d.hand.is_none() => {
            view = d.page(j);
        }
        (0, Some(at)) => {
            message = d.why_refused(at);
            clicks::pickup(&mut d, at, right);
        }
        (1, Some(Spot::Result)) => message = d.take_results(),
        (1, Some(Spot::Filter(i))) => message = d.enqueue(Some(i), None, true).unwrap_or_else(|| d.filter(Some(i), None)),
        (1, Some(Spot::Inv(i))) if filters > 0 => {
            if let Some(stack) = d.inv[i].clone() {
                message = d.enqueue(None, Some(stack.clone()), false).unwrap_or_else(|| d.filter(None, Some(stack)));
            }
        }
        (1, Some(at)) => message = d.shift(at),
        (2, Some(at)) if matches!(button, 0..=8) || button as usize == OFFHAND => {
            let key = Spot::Inv(button as usize);
            match at {
                Spot::Result if d.get(key).is_none() => {
                    if let Some(out) = d.result() {
                        d.craft();
                        // A remainder can take the slot first.
                        if clicks::fill(&mut d, &out, out.count(), &[key]) == 0 {
                            d.drops.push(out);
                        }
                    }
                }
                Spot::Store(_) | Spot::Cell(_) | Spot::Upgrade(_) | Spot::Inv(_) => clicks::swap(&mut d, at, key),
                _ => {}
            }
        }
        (3, Some(at)) if creative && d.hand.is_none() => {
            d.hand = d.get(at).filter(|s| !contents::is_unknown(s)).and_then(|s| contents::with_count(&s, d.max(&s)));
        }
        (4, Some(Spot::Result)) if d.hand.is_none() => {
            if let Some(out) = d.result() {
                d.craft();
                d.drops.push(out);
            }
        }
        (4, Some(at)) => {
            let thrown = clicks::throw(&mut d, at, right);
            d.drops.extend(thrown);
        }
        (5, _) => {
            if let Some((kind @ 0..=1, over)) = drag {
                let over: Vec<Spot> = over
                    .iter()
                    .filter_map(|over| spot(s, c, bench.is_some(), filters, *over))
                    .filter(|at| matches!(at, Spot::Store(_) | Spot::Cell(_) | Spot::Inv(_)))
                    .collect();
                clicks::spread(&mut d, &over, kind == 1);
            }
        }
        (6, Some(_)) => {
            let cells = (0..9).map(Spot::Cell).collect();
            let stores = if matches!(s.view, View::Main { .. }) { d.stores() } else { Vec::new() };
            clicks::collect(&mut d, &[stores, cells, (9..36).chain(0..9).map(Spot::Inv).collect()].concat());
        }
        _ => {}
    }
    if let Some(j) = d.bench
        && differs(&d.cells, &cells)
        && let Some(up) = d.c.upgrades[j].as_mut()
    {
        upgrades::set_grid(d.host, up, &d.cells);
    }
    let Desk { c: after, inv: inv_after, hand: hand_after, drops, .. } = d;
    let saved: Result<(), ()> = host.transaction(|host, _| {
        if differs(&after.slots, &c.slots) || differs(&after.upgrades, &c.upgrades) {
            let mut bag = places::read(host, uuid, &s.loc).ok_or(())?;
            after.write(&*host, &mut bag, s.kind);
            if !places::write(host, uuid, &s.loc, Some(bag)) {
                return Err(());
            }
        }
        for (i, stack) in inv_after.iter().enumerate() {
            if differs(std::slice::from_ref(stack), &inv[i..=i]) {
                player.set_inventory_slot(host, i as u32, stack.clone()).map_err(|_| ())?;
            }
        }
        if differs(std::slice::from_ref(&hand_after), std::slice::from_ref(&hand)) {
            hold(host, &cursor, hand_after.as_ref())?;
        }
        Ok(())
    });
    if saved.is_err() {
        eprintln!("[sophisticatedcore] a click on {:?} was undone", s.loc);
        return (Outcome::Nothing, Some("That didn't work, nothing moved"));
    }
    // The new upgrade was never in the inventory, where the quest looks for it.
    if let Some(id) = made.and_then(|id| Identifier::parse(&format!("skyblock:had/{}", id.replace(':', "/"))).ok()) {
        let _ = player.award_advancement(host, &id, Some("has"));
    }
    for stack in drops {
        // A refused drop hands the stack back.
        if !matches!(player.drop_stack(host, stack.clone(), true), Ok(None)) {
            places::give_or_drop(host, player, &stack);
        }
    }
    (view.map_or(Outcome::Nothing, Outcome::View), message)
}

fn differs(a: &[Option<ItemStack>], b: &[Option<ItemStack>]) -> bool {
    a.iter().zip(b).any(|pair| match pair {
        (None, None) => false,
        (Some(a), Some(b)) => a.count() != b.count() || !contents::same(a, b),
        _ => true,
    })
}

/// Puts `stack` on the cursor in place of what it holds.
fn hold(host: &mut dyn ServerHost, cursor: &ItemPlace, stack: Option<&ItemStack>) -> Result<(), ()> {
    host.transaction(|host, tx| {
        if let Some(old) = cursor.resource(host) {
            let n = cursor.amount(host);
            if cursor.extract(host, tx, &old, n) != n {
                return Err(());
            }
        }
        match stack {
            Some(s) if cursor.insert(host, tx, &mod_api::ItemResource::of(s), s.count()) != s.count() => Err(()),
            _ => Ok(()),
        }
    })
}

/// A stored stack with its real count. The game draws up to 9999 over a slot.
fn shown(st: &ItemStack) -> Option<ItemStack> {
    contents::with_count(st, st.count().min(9999))
}

/// What an upgrade does with its present settings, for its page.
fn explained(host: &dyn Host, up: &ItemStack, u: &upgrades::Upgrade) -> Vec<String> {
    let listed = upgrades::filters(host, up, u.filters).iter().any(Option::is_some);
    if matches!(u.kind, Kind::Smelting(..)) {
        let line = match (crate::smelting::mode(up, u, listed), listed) {
            (Mode::First, false) => "Cooks ores and food. Shift-click one to cook it first",
            (Mode::First, true) => "Cooks the list in order, then other ores and food",
            (Mode::Only, _) => "Cooks only the list, in order",
            (Mode::Not, true) => "Cooks everything but the list",
            (Mode::Not, false) => "Cooks everything it can, also equipment",
        };
        return vec![line.into()];
    }
    let does = match u.kind {
        Kind::Pickup => "Picks up",
        Kind::Filter => "Lets in",
        Kind::Magnet => "Pulls in",
        Kind::Feeding => "Feeds you",
        Kind::Compacting => "Compacts",
        Kind::Void => "Destroys",
        Kind::Restock => "Takes from a chest",
        Kind::Deposit => "Puts in a chest",
        Kind::Refill => "Refills your hand with",
        _ => return Vec::new(),
    };
    let kin = if upgrades::match_mod(up) { "items of the same mods" } else { "the items above" };
    let first = match (upgrades::allow_list(up, u), listed) {
        (true, true) => format!("{does} only {kin}"),
        (true, false) => "!Does nothing yet. Add items above".into(),
        (false, true) => format!("{does} all but {kin}"),
        (false, false) => format!("{does} everything it can"),
    };
    vec![first, "Shift-click an item below to add it".into()]
}

/// A stack that is only shown, with gray lines below its name.
fn noted(mut stack: ItemStack, lines: &[&str]) -> ItemStack {
    let line = |text: &&str| Tag::compound([("text", Tag::String((*text).into())), ("color", Tag::String("gray".into())), ("italic", Tag::Byte(0))]);
    let mut patch = Compound::new();
    patch.insert("minecraft:lore".into(), Tag::List(lines.iter().map(line).collect()));
    let _ = stack.apply_components(&patch);
    stack
}

/// The next tier, with what it costs and what is there.
fn offered(host: &dyn Host, tier: &Tier, c: &Contents, inv: &[Option<ItemStack>]) -> Option<ItemStack> {
    let have: Vec<(u32, u32, String)> = tier.cost.iter().map(|(id, need)| (held(host, id, &c.slots, inv), *need, crate::fuel::name(id))).collect();
    let mut lines: Vec<String> = have.iter().map(|(have, need, name)| format!("{} {name} ({}/{need})", if have >= need { "+" } else { "-" }, have.min(need))).collect();
    lines.push(if have.iter().all(|(have, need, _)| have >= need) { "Click: upgrade, settings stay" } else { "Put the rest in the backpack or your inventory" }.into());
    Some(noted(item(host, tier.to)?, &lines.iter().map(String::as_str).collect::<Vec<_>>()))
}

/// A fuel's switch. It shines while the fuel is on.
fn fuel_switch(host: &dyn Host, fuel: &Fuel, on: bool, reach: &str) -> Option<ItemStack> {
    let (name, click) = if on { ("Burns", "Click: don't burn it") } else { ("Doesn't burn", "Click: burn it") };
    let mut up = button(host, fuel.icon, &format!("{name} {}", fuel.name), &[reach, "Weaker fuel burns first", click])?;
    let mut patch = Compound::new();
    patch.insert("minecraft:enchantment_glint_override".into(), Tag::Byte(i8::from(on)));
    let _ = up.apply_components(&patch);
    Some(up)
}

/// An installed upgrade, with a hint when it has settings.
fn upgrade_shown(host: &dyn Host, s: &Session, c: &Contents, up: &ItemStack) -> ItemStack {
    let mut up = up.clone();
    let mut lines: Vec<Tag> = Vec::new();
    let push_line = |lines: &mut Vec<Tag>, text: String, color: &str| {
        lines.push(Tag::compound([
            ("text", Tag::String(text.as_str().into())),
            ("color", Tag::String(color.into())),
            ("italic", Tag::Byte(0)),
        ]));
    };
    match upgrades::of(host, &up) {
        Some(u) if matches!(u.kind, Kind::Smelting(..)) => {
            for line in crate::smelting::report(host, &up, c, !matches!(s.loc, Loc::Placed { .. })).0 {
                match line.strip_prefix('!') {
                    Some(line) => push_line(&mut lines, line.into(), "red"),
                    None => push_line(&mut lines, line, "gold"),
                }
            }
            push_line(&mut lines, "Right-click to choose what it cooks and burns".into(), "gray");
        }
        Some(u) if u.filters > 0 => push_line(&mut lines, "Right-click for settings".into(), "gray"),
        Some(u) if u.kind == Kind::Crafting && !s.wide => push_line(&mut lines, "Right-click for the crafting grid".into(), "gray"),
        _ => return up,
    }
    let mut patch = Compound::new();
    patch.insert("minecraft:lore".into(), Tag::List(lines));
    let _ = up.apply_components(&patch);
    up
}

/// What the menu shows for the session's view.
pub fn render(host: &mut dyn ServerHost, s: &Session, c: &Contents) -> Vec<Option<ItemStack>> {
    // Only an upgrade's page shows what the player can pay for.
    let inv = match (&s.view, host.player(CRAFT_PLAYER.get())) {
        (View::Settings { .. }, Some(player)) => places::inventory(host, player),
        _ => Vec::new(),
    };
    let host: &dyn ServerHost = host;
    // The backpack's own screen draws its unused places. A chest screen needs an item there.
    let fill = if s.wide { None } else { filler(host) };
    let mut out: Vec<Option<ItemStack>> = vec![fill; s.own_slots()];
    let base = s.control();
    let bench = crafting_slot(host, c);
    let cells = bench.and_then(|j| c.upgrades[j].as_ref()).map(|up| upgrades::grid(host, up));
    let result = |cells: &[Option<ItemStack>]| craft_result(host, s, cells).map(|m| m.output);
    let clear = button(host, "minecraft:barrier", "Clear grid", &["Puts the ingredients back in the storage"]);
    match &s.view {
        View::Main { page } => {
            for (i, st) in c.slots.iter().skip(page * s.page_size()).take(s.page_size()).enumerate() {
                out[i] = st.as_ref().and_then(shown);
            }
            out[base] = button(host, "minecraft:hopper", "Sort", &["Or middle-click the storage"]);
            for (j, up) in c.upgrades.iter().enumerate() {
                out[base + 1 + j] = match up {
                    Some(up) => Some(upgrade_shown(host, s, c, up)),
                    None if s.wide => None,
                    None => button(host, "minecraft:light_gray_stained_glass_pane", "Upgrade slot", &[]),
                };
            }
            if s.pages() > 1 {
                let name = format!("Page {} of {}", page + 1, s.pages());
                out[base + 8] = button(host, "minecraft:paper", &name, &["Click: next page", "Right-click: previous page"]);
            } else if bench.is_some() && !s.wide {
                out[base + 8] = button(host, "minecraft:crafting_table", "Crafting grid", &[]);
            }
            if s.wide && let Some(cells) = cells {
                let at = base + CONTROLS;
                out[at + CLEAR] = clear;
                out[at + MARK] = item(host, "minecraft:crafting_table");
                out[at + OUT] = result(&cells);
                out[at..at + 9].clone_from_slice(&cells);
            }
        }
        View::Crafting { .. } => {
            let cells = cells.unwrap_or_else(|| vec![None; 9]);
            out[RESULT] = result(&cells);
            for (cell, at) in cells.into_iter().zip(GRID) {
                out[at] = cell;
            }
            out[base] = button(host, "minecraft:arrow", "Back", &[]);
            out[base + 8] = clear;
        }
        View::Settings { slot } => {
            let Some(up) = c.upgrades.get(*slot).cloned().flatten() else { return out };
            let Some(u) = upgrades::of(host, &up) else { return out };
            let filters = upgrades::filters(host, &up, u.filters);
            let count = filters.len();
            let count_listed = filters.iter().flatten().count();
            let mut words = explained(host, &up, &u);
            let mut bar = None;
            if matches!(u.kind, Kind::Smelting(..)) {
                let (now, percent) = crate::smelting::report(host, &up, c, !matches!(s.loc, Loc::Placed { .. }));
                words.extend(now);
                bar = percent;
            }
            let cooking = matches!(u.kind, Kind::Smelting(..));
            for (cell, x) in out.iter_mut().zip(filters) {
                *cell = x.map(|x| {
                    let stored: u32 = c.slots.iter().flatten().filter(|stack| stack.same_item(&x)).map(ItemStack::count).sum();
                    let stored = format!("{stored} in the backpack");
                    if cooking { noted(x, &[&stored, "Click: cook it next", "Right-click: take it off the list"]) } else { noted(x, &["Click: take it off the list"]) }
                });
            }
            if s.wide {
                for (j, tab) in c.upgrades.iter().enumerate() {
                    out[base + 1 + j] = tab.clone().map(|tab| {
                        let has_page = upgrades::of(host, &tab).is_some_and(|u| u.filters > 0 || u.kind == Kind::Crafting);
                        if j == *slot { noted(tab, &["This page"]) } else if has_page { noted(tab, &["Click: open its page"]) } else { noted(tab, &["It has no settings"]) }
                    });
                }
            }
            out[base] = button(host, "minecraft:arrow", "Back", &[]);
            if u.kind != Kind::Refill {
                out[switch(s, 2)] = if cooking {
                    let listed = count_listed > 0;
                    match crate::smelting::mode(&up, &u, listed) {
                        Mode::First if listed => button(host, "minecraft:white_wool", "The list first", &["Then other raw ores and food", "Click: cook only the list"]),
                        Mode::First => button(host, "minecraft:white_wool", "Automatic", &["Cooks raw ores and food", "Click: cook everything but the list"]),
                        Mode::Only => button(host, "minecraft:yellow_wool", "Only the list", &["Nothing else cooks", "Click: cook everything but the list"]),
                        Mode::Not => button(host, "minecraft:black_wool", "All but the list", &["Also equipment, which melts into nuggets", "Click: cook the list first"]),
                    }
                } else if upgrades::allow_list(&up, &u) {
                    button(host, "minecraft:white_wool", "Allow list", &["Only listed items match", "Click: switch to a block list"])
                } else {
                    button(host, "minecraft:black_wool", "Block list", &["Listed items don't match; an empty list matches everything", "Click: switch to an allow list"])
                };
                out[switch(s, 3)] = if upgrades::match_mod(&up) {
                    button(host, "minecraft:book", "Match by mod", &["Click: match by item"])
                } else {
                    button(host, "minecraft:paper", "Match by item", &["Click: match by mod"])
                };
            }
            if let Kind::Smelting(oven) = u.kind {
                for ((n, fuel), on) in FUELS.iter().enumerate().zip(crate::smelting::switches(&up)) {
                    out[switch(s, 4 + n)] = fuel_switch(host, fuel, on, &oven.reach(fuel));
                }
            }
            if u.kind == Kind::Void {
                out[switch(s, 4)] = if upgrades::flag(&up, "shouldVoidOverflow", false) {
                    button(host, "minecraft:lava_bucket", "Void overflow", &["Matching items are voided only when they don't fit", "Click: void every matching item"])
                } else {
                    button(host, "minecraft:bucket", "Void all matching", &["Matching items are voided as they are picked up", "Click: void only what doesn't fit"])
                };
            }
            if u.kind == Kind::Magnet {
                out[switch(s, 4)] = if upgrades::flag(&up, "pickupItems", true) {
                    button(host, "minecraft:hopper", "Picks up items", &["Click: don't pick up items"])
                } else {
                    button(host, "minecraft:barrier", "Doesn't pick up items", &["Click: pick up items"])
                };
                out[switch(s, 5)] = if upgrades::flag(&up, "pickupXp", true) {
                    button(host, "minecraft:experience_bottle", "Pulls experience", &["Click: don't pull experience orbs"])
                } else {
                    button(host, "minecraft:glass_bottle", "Doesn't pull experience", &["Click: pull experience orbs"])
                };
            }
            if s.wide {
                // The screen shows as many filter slots as this hidden stack has books, and the words on it.
                out[base + CONTROLS + MARK] = item(host, "minecraft:book").and_then(|b| contents::with_count(&b, count as u32)).map(|mut book| {
                    let mut data = contents::custom_data(&book);
                    contents::put(&mut data, "sky_words", Tag::String(words.join("\n").as_str().into()));
                    if let Some(percent) = bar {
                        contents::put(&mut data, "sky_bar", Tag::Int(percent as i32));
                    }
                    contents::set_custom_data(&mut book, data);
                    book
                });
            }
            let better = tier(&contents::item_id(host, &up)).and_then(|tier| offered(host, tier, c, &inv));
            out[offer(s)] = better.or(Some(up));
        }
    }
    out
}
