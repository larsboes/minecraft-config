//! A middle click sorts the container or the main inventory under the pointer. The hotbar stays as it is.
//! It works out all slot clicks at once and sends them together, as if the player clicked them.
use mod_api::{ClientHost, CrosshairTarget, Flow, ItemStack, MenuClick, MenuRef, MenuSlotKind, MouseButton, ScreenMouseButtonPressedPreEvent};
use std::sync::Mutex;

static JOB: Mutex<Option<(MenuRef, Vec<usize>)>> = Mutex::new(None);

const MIDDLE: i32 = 2;
/// Sophisticated's backpacks, chests and barrels show their buttons as items. This one sorts.
const BUTTON: (&str, &str) = ("minecraft:hopper", "Sort");
/// Endings of the vanilla blocks that only store.
const STORES: [&str; 6] = ["chest", "barrel", "shulker_box", "hopper", "dispenser", "dropper"];

pub fn click(host: &dyn ClientHost, event: &ScreenMouseButtonPressedPreEvent<'_>) -> Flow {
    if i32::from(event.button) == MIDDLE && let Some(job) = aim(host) {
        *JOB.lock().unwrap() = Some(job);
        return Flow::Cancel;
    }
    Flow::Continue
}

pub fn tick(host: &mut dyn ClientHost) {
    let Some((menu, slots)) = JOB.lock().unwrap().take() else { return };
    let clicks = match slots[..] {
        [button] => vec![left(button)],
        _ => plan(host, menu, &slots).unwrap_or_default(),
    };
    if !clicks.is_empty() {
        menu.click(host, &clicks);
    }
}

/// The slots to sort, or the one button that sorts them. None in creative, where a middle click copies the item.
fn aim(host: &dyn ClientHost) -> Option<(MenuRef, Vec<usize>)> {
    let menu = host.screen_menu()?;
    let slot = menu.hovered_slot(host)?;
    if menu.carried(host)?.is_some() {
        return None;
    }
    let kinds = menu.slot_kinds(host)?;
    let of = |wanted: fn(&MenuSlotKind) -> bool| (0..kinds.len()).filter(|i| wanted(&kinds[*i])).collect::<Vec<_>>();
    match kinds.get(slot)? {
        MenuSlotKind::Player(9..=35) => Some((menu, of(|k| matches!(k, MenuSlotKind::Player(9..=35))))),
        MenuSlotKind::Storage => {
            let slots = of(|k| matches!(k, MenuSlotKind::Storage));
            let button = slots.iter().copied().find(|i| {
                let item = menu.slot(host, *i).flatten();
                item.is_some_and(|s| s.item().id(host) == *BUTTON.0 && host.hover_name(&s) == BUTTON.1)
            });
            match button {
                Some(button) => Some((menu, vec![button])),
                // The crafting view has no Sort button. Never rearrange its cells as a chest.
                None if menu.kind(host).flatten().is_some_and(|id| id.starts_with("sophisticatedbackpacks:"))
                    || slots.last().is_some_and(|i| menu.slot(host, *i).flatten().is_some_and(|s|
                        s.item().id(host) == "minecraft:barrier" && host.hover_name(&s) == "Clear grid")) => None,
                None => stores(host).then_some((menu, slots)),
            }
        }
        _ => None,
    }
}

/// Whether the open screen belongs to a container of the plain game. The screen itself does not tell:
/// Tom's terminal looks like a chest, and a click there takes items out.
fn stores(host: &dyn ClientHost) -> bool {
    let Some(CrosshairTarget::Block { state, .. }) = host.crosshair_target() else { return false };
    let id = state.block().id(host).to_string();
    id.strip_prefix("minecraft:").is_some_and(|name| STORES.iter().any(|end| name.ends_with(end)))
}

fn left(slot: usize) -> MenuClick {
    MenuClick::Pickup { slot: Some(slot), button: MouseButton::Left }
}

/// A slot while planning: which kind of item, how many, and how many fit.
type Pile = Option<(usize, u32, u32)>;

/// Picks up `from`, clicks `to`, and puts what is left in the hand back.
fn shift(piles: &mut [Pile], from: usize, to: usize, clicks: &mut Vec<usize>) {
    clicks.extend([from, to]);
    let Some((kind, held, most)) = piles[from].take() else { return };
    let rest = match piles[to] {
        Some((there, count, _)) if there == kind => {
            let moved = held.min(most.saturating_sub(count));
            piles[to] = Some((kind, count + moved, most));
            (held > moved).then_some((kind, held - moved, most))
        }
        other => {
            piles[to] = Some((kind, held, most));
            other
        }
    };
    if rest.is_some() {
        clicks.push(from);
        piles[from] = rest;
    }
}

fn plan(host: &dyn ClientHost, menu: MenuRef, slots: &[usize]) -> Option<Vec<MenuClick>> {
    let mut kinds: Vec<ItemStack> = Vec::new();
    let mut piles: Vec<Pile> = Vec::new();
    for &slot in slots {
        let Some(stack) = menu.slot(host, slot)? else {
            piles.push(None);
            continue;
        };
        let most = menu.stack_limit(host, &stack)?;
        // Too many for one hand: a click would not move all of them.
        if stack.count() > most {
            return None;
        }
        let kind = kinds.iter().position(|k| k.same_item(&stack) && k.same_components(&stack)).unwrap_or_else(|| {
            kinds.push(stack.clone());
            kinds.len() - 1
        });
        piles.push(Some((kind, stack.count(), most)));
    }
    let names: Vec<String> = kinds.iter().map(|k| k.item().id(host).to_string()).collect();
    Some(arrange(piles, &names).into_iter().map(|i| left(slots[i])).collect())
}

/// The clicks that fill up stacks and order them by name. Empty slots go last.
fn arrange(mut piles: Vec<Pile>, names: &[String]) -> Vec<usize> {
    let mut clicks = Vec::new();
    for to in 0..piles.len() {
        for from in to + 1..piles.len() {
            if let (Some((a, count, most)), Some((b, ..))) = (piles[to], piles[from])
                && a == b
                && count < most
            {
                shift(&mut piles, from, to, &mut clicks);
            }
        }
    }
    let rank = |pile: &Pile| pile.map(|(kind, count, _)| (&names[kind], kind, std::cmp::Reverse(count)));
    for to in 0..piles.len() {
        let best = (to..piles.len()).filter(|i| piles[*i].is_some()).min_by_key(|i| rank(&piles[*i]));
        if let Some(from) = best
            && rank(&piles[from]) != rank(&piles[to])
        {
            shift(&mut piles, from, to, &mut clicks);
        }
    }
    clicks
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Plays the clicks on real piles, as the game does.
    fn play(mut piles: Vec<Pile>, clicks: &[usize]) -> Vec<Pile> {
        let mut hand: Pile = None;
        for &at in clicks {
            match (hand, piles[at]) {
                (Some((a, held, most)), Some((b, count, _))) if a == b => {
                    let moved = held.min(most - count);
                    piles[at] = Some((a, count + moved, most));
                    hand = (held > moved).then_some((a, held - moved, most));
                }
                (held, there) => {
                    piles[at] = held;
                    hand = there;
                }
            }
        }
        assert_eq!(hand, None, "nothing stays in the hand");
        piles
    }

    #[test]
    fn sorts_without_losing_items() {
        let names: Vec<String> = ["d", "a", "c", "b"].map(String::from).into();
        let mut seed = 7_u32;
        let mut next = |n: u32| {
            seed = seed.wrapping_mul(1_103_515_245).wrapping_add(12345);
            (seed >> 16) % n
        };
        for _ in 0..500 {
            let piles: Vec<Pile> = (0..54)
                .map(|_| {
                    let (kind, full) = (next(4) as usize, next(2) == 0);
                    let most = if kind == 3 { 1 } else { 64 };
                    (next(3) > 0).then(|| (kind, if full { most } else { next(most) + 1 }, most))
                })
                .collect();
            let after = play(piles.clone(), &arrange(piles.clone(), &names));
            let total = |piles: &[Pile], kind| piles.iter().flatten().filter(|p| p.0 == kind).map(|p| p.1).sum::<u32>();
            for kind in 0..4 {
                assert_eq!(total(&piles, kind), total(&after, kind));
                let open = after.iter().flatten().filter(|p| p.0 == kind && p.1 < p.2).count();
                assert!(open <= 1, "one open stack at most");
            }
            let order: Vec<_> = after.iter().map(|p| p.map(|p| &names[p.0])).collect();
            let used = order.iter().flatten().count();
            assert!(order[..used].iter().all(Option::is_some));
            assert!(order[..used].is_sorted());
            assert_eq!(arrange(after, &names), Vec::<usize>::new(), "a second sort does nothing");
        }
    }
}
