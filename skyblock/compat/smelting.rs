//! Cooking upgrades on carried storage. The existing carried-item loop calls this once a second.
use crate::{
    contents, fuel,
    ticking::Carried,
    upgrades::{self, Kind},
};
use mod_api::{Identifier, ItemStack, RecipeInput, ServerHost, Tag};

pub fn counter(up: &ItemStack, key: &str) -> u32 {
    contents::get_int(&contents::custom_data(up), key)
        .unwrap_or(0)
        .max(0) as u32
}

fn progress(up: &mut ItemStack, recipe: &str, elapsed: u32, burn: u32) {
    let mut data = contents::custom_data(up);
    contents::put(&mut data, "sky_recipe", Tag::String(recipe.into()));
    contents::put(&mut data, "sky_elapsed", Tag::Int(elapsed as i32));
    contents::put(&mut data, "sky_burn_left", Tag::Int(burn as i32));
    contents::set_custom_data(up, data);
}

pub fn tick(host: &dyn ServerHost, uuid: u128, c: &mut Carried) -> bool {
    if !c
        .contents
        .upgrades
        .iter()
        .flatten()
        .any(|up| upgrades::of(host, up).is_some_and(|u| matches!(u.kind, Kind::Smelting(..))))
    {
        return false;
    }
    let Some(player) = host.player(uuid) else {
        return false;
    };
    let Some(dim) = player.dimension(host).map(|d| d.to_string()) else {
        return false;
    };
    let Some(level) = host.level(&dim) else {
        return false;
    };
    let mult = upgrades::multiplier(host, c.kind, &c.contents.upgrades);
    let mut changed = false;
    for up in c.contents.upgrades.iter_mut().flatten() {
        let Some(k) = upgrades::of(host, up) else {
            continue;
        };
        let Kind::Smelting(ty, speed) = k.kind else {
            continue;
        };
        if upgrades::allow_list(up, &k)
            && upgrades::filters(host, up, k.filters)
                .iter()
                .all(Option::is_none)
        {
            continue;
        }
        let Ok(ty) = Identifier::parse(ty) else {
            continue;
        };
        let burn = counter(up, "sky_burn_left");
        let slots = &mut c.contents.slots;
        for slot in 0..slots.len() {
            let Some(st) = &slots[slot] else { continue };
            if !upgrades::matches(host, up, &k, st) {
                continue;
            }
            let Some(one) = contents::with_count(st, 1) else {
                continue;
            };
            let Ok(Some(m)) = level.recipe_for(host, &ty, &RecipeInput::Single(one)) else {
                continue;
            };

            // Recipe time is in furnace ticks. Fast stations halve the time, not the fuel cost.
            let cost = if m.processing_time == 0 {
                200
            } else {
                m.processing_time
            };
            let cook_ticks = cost.div_ceil(speed);
            // Reserve input and fuel before inserting output. Charcoal cannot fuel its own recipe.
            let mut trial = slots.clone();
            trial[slot] = st.clone().shrink(1);
            let fuels = trial.iter().enumerate().filter_map(|(i, stack)| {
                let stack = stack.as_ref()?;
                Some((i, contents::item_id(host, stack), stack.count()))
            });
            let Some(charge) = fuel::plan(burn, cost, slot, fuels) else {
                continue;
            };
            for (i, count) in charge.take {
                trial[i] = trial[i].take().and_then(|stack| stack.shrink(count));
            }
            let mut products = std::iter::once(&m.output).chain(m.remainders.iter().flatten());
            if !products.all(|stack| {
                let limit = upgrades::limit(host, stack, mult);
                contents::insert(&mut trial, stack, stack.count(), limit) == stack.count()
            }) {
                continue;
            }

            let recipe = m.recipe.to_string();
            let elapsed = if contents::get_str(&contents::custom_data(up), "sky_recipe").as_deref()
                == Some(recipe.as_str())
            {
                counter(up, "sky_elapsed").saturating_add(20)
            } else {
                20
            };
            if elapsed >= cook_ticks {
                *slots = trial;
                progress(up, "", 0, charge.left);
            } else {
                progress(up, &recipe, elapsed, burn);
            }
            changed = true;
            break;
        }
    }
    changed
}
