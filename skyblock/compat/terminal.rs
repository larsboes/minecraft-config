//! Clicks in Tom's Storage terminals, as in a plain chest (`clicks`). The list is the network: a click takes a
//! stack onto the cursor, and a click with a full cursor stores it. Only a Shift-click moves items across at once.
use crate::clicks::{self, Table};
use super::*;

#[derive(Clone, Copy, Debug, PartialEq)]
enum Spot {
    Cell(usize),
    Inv(usize),
}

/// What a click can change besides the network. It is saved with the network's changes or not at all.
#[derive(Clone, PartialEq)]
struct Held {
    cells: Vec<Option<ItemStack>>,
    inv: Vec<Option<ItemStack>>,
    hand: Option<ItemStack>,
    drops: Vec<ItemStack>,
    /// False when the game can't show the inventory to a mod. Its slots then only look empty.
    readable: bool,
}

struct Desk<'a> {
    host: &'a dyn ServerHost,
    held: &'a mut Held,
}

impl Table for Desk<'_> {
    type At = Spot;
    type Stack = ItemStack;
    fn get(&self, at: Spot) -> Option<ItemStack> {
        match at {
            Spot::Cell(k) => self.held.cells[k].clone(),
            Spot::Inv(i) => self.held.inv[i].clone(),
        }
    }
    fn set(&mut self, at: Spot, stack: Option<ItemStack>) {
        match at {
            Spot::Cell(k) => self.held.cells[k] = stack,
            Spot::Inv(i) => self.held.inv[i] = stack,
        }
    }
    fn room(&self, at: Spot, stack: &ItemStack) -> u32 {
        if matches!(at, Spot::Inv(_)) && !self.held.readable { 0 } else { self.max(stack) }
    }
    fn gives(&self, _: Spot) -> bool {
        true
    }
    fn hand(&self) -> Option<ItemStack> {
        self.held.hand.clone()
    }
    fn set_hand(&mut self, stack: Option<ItemStack>) {
        self.held.hand = stack;
    }
    fn max(&self, stack: &ItemStack) -> u32 {
        max_stack(self.host, stack).max(1)
    }
    fn count(stack: &ItemStack) -> u32 {
        stack.count()
    }
    fn with(stack: &ItemStack, count: u32) -> Option<ItemStack> {
        ItemResource::of(stack).to_stack(count).filter(|_| count > 0)
    }
    fn same(a: &ItemStack, b: &ItemStack) -> bool {
        a.is_stackable_with(b) || ItemResource::of(a) == ItemResource::of(b)
    }
}

/// The order of a plain chest: hotbar from the right, then the main rows from the end.
fn inventory_order() -> Vec<Spot> {
    (0..9).rev().chain((9..36).rev()).map(Spot::Inv).collect()
}

fn with(stack: &ItemStack, count: u32) -> Option<ItemStack> {
    <Desk<'_> as Table>::with(stack, count)
}

pub(crate) fn made(host: &dyn Host, level: LevelRef, cells: &[Option<ItemStack>]) -> Option<mod_api::RecipeMatch> {
    if cells.iter().all(Option::is_none) {
        return None;
    }
    let input = RecipeInput::Crafting { width: 3, height: 3, slots: cells.to_vec() };
    let kind = Identifier::parse("minecraft:crafting").ok()?;
    level.recipe_for(host, &kind, &input).ok().flatten()
}

/// The network behind the terminal, and what the click holds.
struct Work<'a> {
    level: LevelRef,
    invs: &'a [Inv],
    held: Held,
}

impl Work<'_> {
    fn take(&self, host: &mut dyn ServerHost, stack: &ItemStack, n: u32) -> u32 {
        let res = ItemResource::of(stack);
        host.transaction(|host, tx| Ok::<u32, ()>(net_extract(host, tx, self.level, self.invs, &res, n))).unwrap_or(0)
    }

    /// Up to `n` of `stack` into the network. What stays outside.
    fn store(&self, host: &mut dyn ServerHost, stack: &ItemStack, n: u32) -> Option<ItemStack> {
        with(stack, stack.count() - put_in(host, self.level, self.invs, stack, n))
    }

    fn fill(&mut self, host: &dyn ServerHost, stack: &ItemStack) -> Option<ItemStack> {
        let went = clicks::fill(&mut Desk { host, held: &mut self.held }, stack, stack.count(), &inventory_order());
        with(stack, stack.count() - went)
    }

    /// Into the network, then the inventory. What fits nowhere comes back.
    fn put_away(&mut self, host: &mut dyn ServerHost, stack: &ItemStack) -> Option<ItemStack> {
        let left = self.store(host, stack, stack.count())?;
        self.fill(host, &left)
    }

    /// Uses one of each ingredient and refills the emptied cells from the network: a complete set or nothing.
    /// A partial refill can turn the leftover ingredients into a different recipe.
    fn craft(&mut self, host: &mut dyn ServerHost, found: &mod_api::RecipeMatch) {
        let before = self.held.cells.clone();
        let mut rests = Vec::new();
        for (k, was) in before.iter().enumerate() {
            let Some(was) = was else { continue };
            self.held.cells[k] = with(was, was.count() - 1);
            let rest = found.remainders.get(k).cloned().flatten().filter(|r| r.count() > 0);
            match rest {
                // A used tool stays where it is.
                Some(r) if self.held.cells[k].is_none() && r.same_item(was) => self.held.cells[k] = Some(r),
                Some(r) => rests.push((k, r)),
                None => {}
            }
        }
        let empty: Vec<usize> = (0..9).filter(|k| before[*k].is_some() && self.held.cells[*k].is_none()).collect();
        let refilled = host.transaction(|host, _| {
            let all = empty.iter().all(|k| before[*k].as_ref().is_some_and(|was| self.take(host, was, 1) == 1));
            if all { Ok(()) } else { Err(()) }
        });
        if refilled.is_ok() {
            for k in empty {
                self.held.cells[k] = before[k].as_ref().and_then(|was| with(was, 1));
            }
        }
        for (k, rest) in rests {
            if self.held.cells[k].is_none() {
                self.held.cells[k] = Some(rest);
            } else {
                let left = self.put_away(host, &rest);
                self.held.drops.extend(left);
            }
        }
    }

    /// One craft onto the cursor.
    fn take_result(&mut self, host: &mut dyn ServerHost) {
        let Some(found) = made(&*host, self.level, &self.held.cells) else { return };
        let out = found.output.clone();
        let has = self.held.hand.as_ref().map_or(0, ItemStack::count);
        let fits = self.held.hand.as_ref().is_none_or(|h| <Desk<'_> as Table>::same(h, &out));
        if fits && has + out.count() <= max_stack(&*host, &out) {
            self.craft(host, &found);
            self.held.hand = with(&out, has + out.count());
        }
    }

    /// Crafts into the inventory: a full stack, or as often as the ingredients in the grid allow.
    fn take_results(&mut self, host: &mut dyn ServerHost) {
        let Some(first) = made(&*host, self.level, &self.held.cells).map(|m| m.output) else { return };
        let sets = self.held.cells.iter().flatten().map(ItemStack::count).min().unwrap_or(1);
        for _ in 0..sets.max(max_stack(&*host, &first) / first.count().max(1)).max(1) {
            let Some(found) = made(&*host, self.level, &self.held.cells) else { break };
            if !<Desk<'_> as Table>::same(&found.output, &first) {
                break;
            }
            let was = self.held.inv.clone();
            if self.fill(&*host, &found.output).is_some() {
                self.held.inv = was;
                break;
            }
            self.craft(host, &found);
        }
    }

    /// A click on the list of stored items. `entry` is None on an empty place.
    fn list(&mut self, host: &mut dyn ServerHost, entry: Option<&Entry>, mode: i32, button: i32) -> Result<(), ()> {
        let right = button == 1;
        if mode == 0 && let Some(hand) = self.held.hand.clone() {
            self.held.hand = self.store(host, &hand, if right { 1 } else { hand.count() });
            return Ok(());
        }
        let key = usize::try_from(button).ok().filter(|k| mode == 2 && *k < 9 && self.held.readable);
        if let Some(key) = key && let Some(stack) = self.held.inv[key].clone() {
            self.held.inv[key] = self.store(host, &stack, stack.count());
            return Ok(());
        }
        let Some(e) = entry else { return Ok(()) };
        let stack = e.total.min(u64::from(max_stack(&*host, &e.sample))) as u32;
        let want = match mode {
            0 if right => stack.div_ceil(2),
            4 if self.held.hand.is_some() => return Ok(()),
            4 if !right => 1,
            0 | 1 | 4 => stack,
            2 if key.is_some() => stack,
            _ => return Ok(()),
        };
        let got = self.take(host, &e.sample, want);
        let Some(got) = with(&e.sample, got) else { return Ok(()) };
        match (mode, key) {
            (0, _) => self.held.hand = Some(got),
            (4, _) => self.held.drops.push(got),
            (_, Some(key)) => self.held.inv[key] = Some(got),
            _ => {
                if let Some(left) = self.fill(&*host, &got)
                    && self.store(host, &left, left.count()).is_some()
                {
                    return Err(());
                }
            }
        }
        Ok(())
    }

    /// A click on the grid or the inventory, or outside the window.
    fn plain(&mut self, host: &mut dyn ServerHost, at: Option<Spot>, mode: i32, button: i32, crafting: bool) {
        let right = button == 1;
        if let (1, Some(at)) = (mode, at) {
            let slot = match at {
                Spot::Cell(k) => self.held.cells[k].take(),
                Spot::Inv(i) => self.held.inv[i].take(),
            };
            let Some(stack) = slot else { return };
            let left = match at {
                Spot::Cell(_) => self.put_away(host, &stack),
                Spot::Inv(_) => self.store(host, &stack, stack.count()),
            };
            Desk { host: &*host, held: &mut self.held }.set(at, left);
            return;
        }
        let mut desk = Desk { host: &*host, held: &mut self.held };
        match (mode, at) {
            (0, Some(at)) => clicks::pickup(&mut desk, at, right),
            (0, None) => {
                if let Some(hand) = desk.held.hand.take() {
                    let n = if right { 1 } else { hand.count() };
                    desk.held.hand = with(&hand, hand.count() - n);
                    desk.held.drops.extend(with(&hand, n));
                }
            }
            (2, Some(at)) if (0..9).contains(&button) => clicks::swap(&mut desk, at, Spot::Inv(button as usize)),
            (4, Some(at)) => {
                let thrown = clicks::throw(&mut desk, at, right);
                desk.held.drops.extend(thrown);
            }
            (6, Some(_)) => {
                let cells = (0..9).filter(|_| crafting).map(Spot::Cell);
                let from: Vec<Spot> = cells.chain((9..36).chain(0..9).map(Spot::Inv)).collect();
                clicks::collect(&mut desk, &from);
            }
            _ => {}
        }
    }
}

fn spot(crafting: bool, slot: i32) -> Option<Spot> {
    if let Some(i) = inventory_slot(slot) {
        return Some(Spot::Inv(i as usize));
    }
    GRID.iter().position(|g| crafting && *g as i32 == slot).map(Spot::Cell)
}

impl Mod {
    pub(crate) fn click(&self, host: &mut dyn ServerHost, ev: &MenuClickedEvent) {
        let uuid = ev.uuid;
        let (mut mode, mut button, mut slot) = (ev.mode, ev.button, ev.slot);
        let (crafting, first, view, dim, term, grid, drag) = {
            let mut sessions = lock(&self.sessions);
            let Some(s) = sessions.get_mut(&uuid) else { return };
            // A drag arrives as start, one click for each slot, and end. The button's low bits name the step.
            match (mode, button & 3) {
                (5, 0) => {
                    s.drag = Some((button >> 2 & 3, Vec::new()));
                    return;
                }
                (5, 1) => {
                    if let Some((_, over)) = &mut s.drag {
                        over.push(slot);
                    }
                    return;
                }
                _ => {}
            }
            (s.crafting, s.page * s.per_page(), s.view.clone(), s.dim.clone(), s.term, s.grid.to_vec(), s.drag.take())
        };
        // A hand that moves a little during a click makes a drag over one slot.
        if mode == 5 && let Some((kind @ 0..=1, over)) = &drag && let [only] = over[..] {
            (mode, button, slot) = (0, *kind, only);
        }
        let Some(player) = host.player(uuid) else { return };
        let Some(cursor) = player.container_menu(&*host).map(|m| m.cursor()) else { return };
        let Some(level) = level_of(&*host, &dim) else { return };
        let invs = terminal_source(host, level, term);
        let l = layout(crafting);
        let own = usize::try_from(slot).ok().filter(|s| *s < OWN_SLOTS);
        if matches!(mode, 0 | 1) && let Some(own) = own && self.control(uuid, &l, own, button) {
            return self.refresh(host, uuid, own == l.search);
        }
        let held = Held {
            cells: grid,
            inv: inventory(&*host, player),
            hand: cursor.stack(host),
            drops: Vec::new(),
            readable: player.inventory_slots(&*host).is_some(),
        };
        let before = held.clone();
        let mut work = Work { level, invs: &invs, held };
        let saved: Result<(), ()> = host.transaction(|host, _| {
            match own {
                _ if mode == 5 => {
                    if let Some((kind @ 0..=1, over)) = &drag {
                        let over: Vec<Spot> = over.iter().filter_map(|s| spot(crafting, *s)).collect();
                        clicks::spread(&mut Desk { host: &*host, held: &mut work.held }, &over, *kind == 1);
                    }
                }
                Some(own) if l.items.contains(&own) => work.list(host, view.get(first + own - l.items.start), mode, button)?,
                Some(RESULT) if crafting => match mode {
                    0 => work.take_result(host),
                    1 => work.take_results(host),
                    _ => {}
                },
                Some(own) if l.clear == Some(own) && matches!(mode, 0 | 1) => {
                    for k in 0..9 {
                        if let Some(stack) = work.held.cells[k].take() {
                            work.held.cells[k] = work.put_away(host, &stack);
                        }
                    }
                }
                _ => {
                    let at = spot(crafting, slot);
                    if at.is_some() || slot < 0 {
                        work.plain(host, at, mode, button, crafting);
                    }
                }
            }
            for (i, stack) in work.held.inv.iter().enumerate() {
                if *stack != before.inv[i] {
                    player.set_inventory_slot(host, i as u32, stack.clone()).map_err(|_| ())?;
                }
            }
            if work.held.hand != before.hand { hold(host, &cursor, work.held.hand.as_ref()) } else { Ok(()) }
        });
        if saved.is_ok() {
            // The grid lives in the session, not in the world, so it changes only after the rest is saved.
            if let Some(s) = lock(&self.sessions).get_mut(&uuid) {
                for (cell, now) in s.grid.iter_mut().zip(work.held.cells) {
                    *cell = now;
                }
            }
            for stack in work.held.drops {
                // A refused drop hands the stack back.
                if !matches!(player.drop_stack(host, stack.clone(), true), Ok(None)) {
                    let _ = player.give_stack(host, stack);
                }
            }
        } else {
            eprintln!("[toms_storage] a click on slot {slot} was undone");
        }
        self.refresh(host, uuid, false);
    }

    /// The page, sort and search buttons. Whether `slot` was one.
    fn control(&self, uuid: u128, l: &Layout, slot: usize, button: i32) -> bool {
        let mut sessions = lock(&self.sessions);
        let Some(s) = sessions.get_mut(&uuid) else { return false };
        let pages = s.pages();
        if slot == l.prev {
            s.page = (s.page + pages - 1) % pages;
        } else if slot == l.next {
            s.page = (s.page + 1) % pages;
        } else if slot == l.sort {
            s.sort = (s.sort + if button == 1 { SORTS.len() - 1 } else { 1 }) % SORTS.len();
        } else if slot == l.search {
            s.search.clear();
            s.page = 0;
        } else {
            return false;
        }
        true
    }
}

/// Whether the player holds a stack in the open menu.
pub(crate) fn holding(host: &mut dyn ServerHost, uuid: u128) -> bool {
    let menu = host.player(uuid).and_then(|p| p.container_menu(&*host));
    menu.is_some_and(|m| m.cursor().stack(host).is_some())
}

/// Puts `stack` on the cursor in place of what it holds.
fn hold(host: &mut dyn ServerHost, cursor: &mod_api::ItemPlace, stack: Option<&ItemStack>) -> Result<(), ()> {
    host.transaction(|host, tx| {
        if let Some(old) = cursor.resource(host) {
            let n = cursor.amount(host);
            if cursor.extract(host, tx, &old, n) != n {
                return Err(());
            }
        }
        match stack {
            Some(s) if cursor.insert(host, tx, &ItemResource::of(s), s.count()) != s.count() => Err(()),
            _ => Ok(()),
        }
    })
}
