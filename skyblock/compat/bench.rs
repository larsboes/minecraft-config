use super::*;

pub(crate) fn shortcut(host: &dyn Host, c: &Contents) -> Option<usize> {
    c.upgrades.iter().position(|up| {
        up.as_ref()
            .and_then(|stack| upgrades::of(host, stack))
            .is_some_and(|u| u.kind == Kind::Crafting)
    })
}

pub(super) fn show(host: &dyn Host, s: &Session, c: &Contents, out: &mut [Option<ItemStack>]) {
    if s.wide {
        for (entry, stack) in out[..s.slots].iter_mut().zip(&c.slots) {
            *entry = stack.as_ref().and_then(|st| shown(host, st));
        }
    }
}

pub(super) fn click(
    s: &Session,
    mut c: Contents,
    cell: usize,
    mut up: ItemStack,
    mut grid: Vec<Option<ItemStack>>,
    host: &dyn Host,
) -> (Outcome, Option<&'static str>) {
    let View::Crafting { slot, selected } = s.view else {
        return (Outcome::Nothing, None);
    };
    if !s.wide || cell >= s.slots {
        return (Outcome::Nothing, None);
    }
    let Some(stack) = c.slots.get(cell).cloned().flatten() else {
        return (Outcome::Nothing, None);
    };
    if contents::is_unknown(&stack) {
        return (Outcome::Nothing, Some(UNKNOWN_MSG));
    }
    let target = selected
        .filter(|&k| grid[k].is_none())
        .or_else(|| grid.iter().position(Option::is_none));
    let Some(k) = target else {
        return (Outcome::Nothing, Some("The grid is full"));
    };
    let Some(one) = contents::with_count(&stack, 1) else {
        return (Outcome::Nothing, None);
    };
    grid[k] = Some(one);
    c.slots[cell] = stack.shrink(1);
    upgrades::set_grid(host, &mut up, &grid);
    c.upgrades[slot] = Some(up);
    let selected = grid.iter().position(Option::is_none);
    (
        Outcome::ChangedView(c, View::Crafting { slot, selected }),
        None,
    )
}
