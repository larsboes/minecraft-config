//! JEI supplies an id, never a trusted stack. Plan against a copy, then save the
//! grid and its source together. A dry run and any failure leave the bag alone.
use crate::{Shared, contents, lock, menu, places, upgrades};
use mod_api::{MenuTransferEvent, RecipeInput, RecipeTransferResult as Result, ServerHost};

pub(super) fn fill(
    shared: &Shared,
    host: &mut dyn ServerHost,
    ev: &MenuTransferEvent<'_>,
) -> Result {
    let Some(mut session) = lock(&shared.sessions).get(&ev.player).cloned() else {
        return Result::NotIntoMenu;
    };
    if host.menu(ev.player, session.window).is_none() {
        return Result::NotIntoMenu;
    }
    let Some(loc) = places::find(host, ev.player, &session.loc, session.id) else {
        return Result::NotIntoMenu;
    };
    let Some((mut bag, kind)) = places::storage_at(host, ev.player, &loc) else {
        return Result::NotIntoMenu;
    };
    let mut c = contents::Contents::read(host, &bag, kind);
    let Some(slot) = menu::bench::shortcut(host, &c) else {
        return Result::NotIntoMenu;
    };
    let multiplier = upgrades::multiplier(host, kind, &c.upgrades);
    let Some(up) = c.upgrades[slot].as_mut() else {
        return Result::NotIntoMenu;
    };
    let mut grid = upgrades::grid(host, up);
    for stack in grid.iter_mut().filter_map(Option::take) {
        let limit = upgrades::limit(host, &stack, multiplier);
        if contents::is_unknown(&stack)
            || !menu::may_store(host, kind, &stack)
            || contents::insert(&mut c.slots, &stack, stack.count(), limit) != stack.count()
        {
            return Result::NoRoom;
        }
    }
    let recipes = host.recipes_of_type("minecraft:crafting");
    let Some(recipe) = recipes.iter().find(|r| r.id == ev.recipe) else {
        return Result::NotIntoMenu;
    };
    let count = recipe.ingredients.len();
    if !(1..=9).contains(&count) {
        return Result::NotIntoMenu;
    }
    let cells: Vec<usize> = match recipe.json["type"].as_str().unwrap_or_default() {
        "minecraft:crafting_shapeless" => (0..count).collect(),
        "minecraft:crafting_shaped" => {
            let Some(rows) = recipe.json["pattern"].as_array() else {
                return Result::NotIntoMenu;
            };
            let mut cells = Vec::new();
            for (row, line) in rows.iter().enumerate() {
                let Some(line) = line.as_str() else {
                    return Result::NotIntoMenu;
                };
                if row >= 3 || line.chars().count() > 3 {
                    return Result::NotIntoMenu;
                }
                for (column, ch) in line.chars().enumerate() {
                    if ch != ' ' {
                        cells.push(row * 3 + column);
                    }
                }
            }
            cells
        }
        _ => return Result::NotIntoMenu,
    };
    if cells.len() != count {
        return Result::NotIntoMenu;
    }
    // Reserve exact items before broad tags. The upgrade refills one set at a time.
    let mut picks: Vec<_> = cells.into_iter().zip(&recipe.ingredients).collect();
    picks.sort_by_key(|(_, ingredient)| ingredient.items.len());
    for (cell, ingredient) in picks {
        let Some(source) = c.slots.iter_mut().find(|s| {
            s.as_ref().is_some_and(|st| {
                !contents::is_unknown(st) && ingredient.items.contains(&contents::item_id(host, st))
            })
        }) else {
            return Result::Missing;
        };
        let Some(stack) = source.take() else {
            return Result::Missing;
        };
        grid[cell] = contents::with_count(&stack, 1);
        *source = stack.shrink(1);
    }
    let Some(level) = host.player(ev.player).and_then(|p| p.level(host)) else {
        return Result::NotIntoMenu;
    };
    let input = RecipeInput::Crafting {
        width: 3,
        height: 3,
        slots: grid.clone(),
    };
    let Ok(key) = mod_api::Identifier::parse("minecraft:crafting") else {
        return Result::NotIntoMenu;
    };
    let Ok(Some(found)) = level.recipe_for(host, &key, &input) else {
        return Result::Missing;
    };
    if found.recipe.to_string() != ev.recipe {
        return Result::Missing;
    }
    if !ev.dry_run {
        upgrades::set_grid(host, up, &grid);
        c.write(host, &mut bag, kind);
        if !places::write(host, ev.player, &loc, Some(bag)) {
            return Result::NoRoom;
        }
        session.view = menu::View::Crafting {
            slot,
            selected: None,
            page: 0,
        };
        if shared.refresh(host, ev.player, &mut session) {
            lock(&shared.sessions).insert(ev.player, session);
        } else {
            shared.close(host, ev.player);
        }
    }
    Result::Moves
}
