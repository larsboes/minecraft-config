use super::*;

pub(crate) fn shortcut(host: &dyn Host, c: &Contents) -> Option<usize> {
    c.upgrades.iter().position(|up| {
        up.as_ref()
            .and_then(|stack| upgrades::of(host, stack))
            .is_some_and(|u| u.kind == Kind::Crafting)
    })
}

fn layout(s: &Session) -> crate::ingredients::Ingredients {
    crate::ingredients::Ingredients {
        columns: s.columns.unwrap_or(9),
        cells: s.control(),
    }
}

pub(super) fn show(
    host: &dyn Host,
    s: &Session,
    c: &Contents,
    page: usize,
    out: &mut [Option<ItemStack>],
) {
    let layout = layout(s);
    for (cell, entry) in out.iter_mut().enumerate() {
        if let Some(index) = layout.index(cell, page) {
            *entry = c
                .slots
                .get(index)
                .and_then(Option::as_ref)
                .and_then(|st| shown(host, st));
        }
    }
    let pages = layout.pages(c.slots.len());
    if pages > 1 {
        out[s.control() + 6] = button(
            host,
            "minecraft:paper",
            &format!("Ingredients {} / {pages}", page + 1),
            &["Click for more stored items"],
        );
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
    let View::Crafting {
        slot,
        selected,
        page,
    } = s.view
    else {
        return (Outcome::Nothing, None);
    };
    let layout = layout(s);
    if cell == s.control() + 6 {
        let page = (page + 1) % layout.pages(c.slots.len());
        return (
            Outcome::View(View::Crafting {
                slot,
                selected,
                page,
            }),
            None,
        );
    }
    let Some(index) = layout.index(cell, page) else {
        return (Outcome::Nothing, None);
    };
    let Some(stack) = c.slots.get(index).cloned().flatten() else {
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
    c.slots[index] = stack.shrink(1);
    upgrades::set_grid(host, &mut up, &grid);
    c.upgrades[slot] = Some(up);
    let selected = grid.iter().position(Option::is_none);
    (
        Outcome::ChangedView(
            c,
            View::Crafting {
                slot,
                selected,
                page,
            },
        ),
        None,
    )
}
