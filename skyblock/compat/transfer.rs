//! JEI supplies an id, never a trusted stack. Plan against a copy, then save the
//! grid and its sources together. A dry run and any failure leave everything alone.
use crate::{Shared, contents, lock, menu, places, upgrades};
use mod_api::serde_json::Value;
use mod_api::{HostTransaction, Identifier, ItemStack, MenuTransferEvent, Recipe, RecipeInput, RecipeTransferResult as Result, ServerHost};
use std::collections::HashSet;

/// The items that an ingredient of a recipe file takes: an id, a `#tag`, or a list of them.
fn items(host: &dyn ServerHost, value: &Value, out: &mut HashSet<String>) {
    match value {
        Value::String(id) => match id.strip_prefix('#') {
            Some(tag) => {
                let tags = host.tags();
                let found = Identifier::parse(tag).ok().and_then(|id| tags.key(&id)).and_then(|tag| tags.items(tag));
                out.extend(found.unwrap_or_default().into_iter().map(|item| item.id(host).to_string()));
            }
            None => {
                out.insert(id.clone());
            }
        },
        Value::Array(any) => any.iter().for_each(|value| items(host, value, out)),
        _ => {}
    }
}

/// Each cell of the grid that the recipe fills, and what fits there. A mod's own kind of recipe
/// (backpack tiers, most of Mekanism) gives Horizon no ingredients, so its file has to.
fn wanted(host: &dyn ServerHost, recipe: &Recipe) -> Option<Vec<(usize, HashSet<String>)>> {
    let known: Vec<_> = recipe.ingredients.iter().map(|i| i.items.clone()).collect();
    if recipe.json["type"] == "minecraft:crafting_shapeless" {
        return (known.len() <= 9).then(|| known.into_iter().enumerate().collect());
    }
    let mut cells = Vec::new();
    for (row, line) in recipe.json["pattern"].as_array()?.iter().enumerate() {
        for (column, symbol) in line.as_str()?.chars().enumerate() {
            if row >= 3 || column >= 3 {
                return None;
            }
            if symbol != ' ' {
                cells.push((row * 3 + column, symbol));
            }
        }
    }
    if known.len() == cells.len() {
        return Some(cells.into_iter().map(|(cell, _)| cell).zip(known).collect());
    }
    if !known.is_empty() {
        return None;
    }
    let listed = cells.into_iter().map(|(cell, symbol)| {
        let mut any = HashSet::new();
        items(host, &recipe.json["key"][symbol.to_string()], &mut any);
        (!any.is_empty()).then_some((cell, any))
    });
    listed.collect()
}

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
    let Some(slot) = menu::bag::crafting_slot(host, &c) else {
        return Result::NotIntoMenu;
    };
    let multiplier = upgrades::multiplier(host, kind, &c.upgrades);
    let Some(up) = c.upgrades[slot].as_mut() else {
        return Result::NotIntoMenu;
    };
    let Some(player) = host.player(ev.player) else {
        return Result::NotIntoMenu;
    };
    let before = places::inventory(host, player);
    let mut own = before[..36].to_vec();
    // The open bag is no ingredient.
    let bag_slot = match loc {
        places::Loc::Inv(i) if i < 36 => Some(i as usize),
        _ => None,
    };
    let mut grid = upgrades::grid(host, up);
    for stack in grid.iter_mut().filter_map(Option::take) {
        if contents::is_unknown(&stack) {
            return Result::NoRoom;
        }
        let mut went = 0;
        if menu::may_store(host, kind, &stack) {
            let limit = upgrades::limit(host, &stack, multiplier);
            went = contents::insert(&mut c.slots, &stack, stack.count(), limit);
        }
        let max = host.max_stack_size(stack.item()).unwrap_or(64).max(1);
        if went + contents::insert(&mut own, &stack, stack.count() - went, max) != stack.count() {
            return Result::NoRoom;
        }
    }
    let recipes = host.recipes_of_type("minecraft:crafting");
    let Some(recipe) = recipes.iter().find(|r| r.id == ev.recipe) else {
        return Result::NotIntoMenu;
    };
    let Some(mut picks) = wanted(host, recipe).filter(|picks| !picks.is_empty()) else {
        return Result::NotIntoMenu;
    };
    // Reserve exact items before broad tags. The upgrade refills one set at a time.
    picks.sort_by_key(|(_, any)| any.len());
    let sets = if ev.max { 64 } else { 1 };
    for n in 0..sets {
        let was = (c.slots.clone(), own.clone(), grid.clone());
        let complete = picks.iter().all(|(cell, any)| {
            let fits = |st: &ItemStack| {
                !contents::is_unknown(st)
                    && match &grid[*cell] {
                        None => any.contains(&contents::item_id(host, st)),
                        Some(placed) => {
                            contents::same(placed, st)
                                && placed.count() < host.max_stack_size(st.item()).unwrap_or(64)
                        }
                    }
            };
            let mine = own.iter_mut().enumerate().filter(|(i, _)| Some(*i) != bag_slot);
            let Some(source) = (c.slots.iter_mut())
                .chain(mine.map(|(_, s)| s))
                .find(|s| s.as_ref().is_some_and(fits))
            else {
                return false;
            };
            let Some(stack) = source.take() else {
                return false;
            };
            grid[*cell] = contents::with_count(&stack, n + 1);
            *source = stack.shrink(1);
            true
        });
        if !complete {
            if n == 0 {
                return Result::Missing;
            }
            (c.slots, own, grid) = was;
            break;
        }
    }
    let Some(level) = player.level(host) else {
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
        let saved = host.transaction(|host, _| {
            if !places::write(host, ev.player, &loc, Some(bag)) {
                return Err(());
            }
            for (i, stack) in own.iter().enumerate() {
                if Some(i) != bag_slot && *stack != before[i] {
                    (player.set_inventory_slot(host, i as u32, stack.clone())).map_err(|_| ())?;
                }
            }
            Ok(())
        });
        if saved.is_err() {
            return Result::NoRoom;
        }
        session.view = menu::View::Main { page: 0 };
        if shared.refresh(host, ev.player, &mut session) {
            lock(&shared.sessions).insert(ev.player, session);
        } else {
            shared.close(host, ev.player);
        }
    }
    Result::Moves
}
