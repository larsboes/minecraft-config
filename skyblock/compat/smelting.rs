//! Cooking upgrades on carried storage. The existing carried-item loop calls this once a second.
use crate::{
    contents::{self, Contents},
    fuel,
    ticking::Carried,
    upgrades::{self, Kind},
};
use mod_api::{Host, Identifier, ItemStack, LevelRef, RecipeInput, ServerHost, Tag};

pub fn counter(up: &ItemStack, key: &str) -> u32 {
    contents::get_int(&contents::custom_data(up), key)
        .unwrap_or(0)
        .max(0) as u32
}

/// Why the upgrade cooks or not, as the last tick found it. The menu puts it into words.
#[derive(Clone, Copy, PartialEq)]
enum Note {
    Idle,
    Cooking,
    NoFuel,
    Full,
}

const NOTE: &str = "sky_note";

fn set_number(up: &mut ItemStack, key: &str, value: u32) {
    let mut data = contents::custom_data(up);
    contents::put(&mut data, key, Tag::Int(value as i32));
    contents::set_custom_data(up, data);
}

/// Without a list, the upgrade cooks raw ores and food, so stored tools and blocks stay as they are.
pub fn picks_itself(host: &dyn Host, up: &ItemStack, k: &upgrades::Upgrade) -> bool {
    upgrades::allow_list(up, k) && upgrades::filters(host, up, k.filters).iter().all(Option::is_none)
}

fn ore_or_food(host: &dyn ServerHost, level: LevelRef, stack: &ItemStack) -> bool {
    if contents::is_unknown(stack) {
        return false;
    }
    if fuel::raw(&contents::item_id(host, stack)) {
        return true;
    }
    // Smokers take only food.
    let (Some(one), Ok(smoking)) = (contents::with_count(stack, 1), Identifier::parse("minecraft:smoking")) else {
        return false;
    };
    matches!(level.recipe_for(host, &smoking, &RecipeInput::Single(one)), Ok(Some(_)))
}

/// What happens now, how much fuel is left, and how far the current item is, in percent.
/// A line that starts with `!` needs the player.
pub fn report(host: &dyn Host, up: &ItemStack, c: &Contents, carried: bool) -> (Vec<String>, Option<u32>) {
    if !carried {
        return (vec!["!Wear or carry the backpack to cook".into()], None);
    }
    let data = contents::custom_data(up);
    let note = counter(up, NOTE);
    let mut bar = None;
    let now = if note == Note::Cooking as u32 {
        bar = Some((counter(up, "sky_elapsed") * 100 / counter(up, "sky_total").max(1)).min(100));
        format!("Cooking {}", fuel::name(&contents::get_str(&data, "sky_input").unwrap_or_default()))
    } else if note == Note::NoFuel as u32 {
        "!No fuel. Put in coal or charcoal".into()
    } else if note == Note::Full as u32 {
        "!No room for the result".into()
    } else {
        "Nothing to cook in the backpack".into()
    };
    let stored = c.slots.iter().flatten().map(|stack| (contents::item_id(host, stack), stack.count()));
    let alone = upgrades::of(host, up).is_some_and(|k| picks_itself(host, up, &k));
    let stored = stored.filter(|(id, _)| !alone || fuel::lasting(id));
    let left = (fuel::total(stored) + u64::from(counter(up, "sky_burn_left"))) / 200;
    let mut lines = vec![now];
    if note != Note::NoFuel as u32 {
        lines.push(format!("Fuel for {left} more items"));
    }
    (lines, bar)
}

fn progress(up: &mut ItemStack, input: &str, total: u32, recipe: &str, elapsed: u32, burn: u32) {
    let mut data = contents::custom_data(up);
    contents::put(&mut data, NOTE, Tag::Int(Note::Cooking as i32));
    contents::put(&mut data, "sky_input", Tag::String(input.into()));
    contents::put(&mut data, "sky_total", Tag::Int(total as i32));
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
        let alone = picks_itself(host, up, &k);
        let mut note = Note::Idle;
        let Ok(ty) = Identifier::parse(ty) else {
            continue;
        };
        let burn = counter(up, "sky_burn_left");
        let slots = &mut c.contents.slots;
        for slot in 0..slots.len() {
            let Some(st) = &slots[slot] else { continue };
            if !(if alone { ore_or_food(host, level, st) } else { upgrades::matches(host, up, &k, st) }) {
                continue;
            }
            let input = contents::item_id(host, st);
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
            let fuels = fuels.filter(|(_, id, _)| !alone || fuel::lasting(id));
            let Some(charge) = fuel::plan(burn, cost, slot, fuels) else {
                note = Note::NoFuel;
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
                note = Note::Full;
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
                progress(up, &input, cook_ticks, "", 0, charge.left);
            } else {
                progress(up, &input, cook_ticks, &recipe, elapsed, burn);
            }
            changed = true;
            note = Note::Cooking;
            break;
        }
        if counter(up, NOTE) != note as u32 {
            set_number(up, NOTE, note as u32);
            changed = true;
        }
    }
    changed
}
