//! Cooking upgrades on carried storage. The existing carried-item loop calls this once a second.
use crate::{
    contents::{self, Contents},
    fuel,
    queue::Mode,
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

/// The fuels that this upgrade burns.
pub fn switches(up: &ItemStack) -> fuel::Switches {
    fuel::FUELS.each_ref().map(|fuel| upgrades::flag(up, fuel.key, fuel.on))
}

const REST: &str = "skyCookRest";

/// Without a list, the upgrade cooks raw ores and food, so stored tools and blocks stay as they are.
/// A list from before the queue keeps its meaning: only its items cook.
pub fn mode(up: &ItemStack, k: &upgrades::Upgrade, listed: bool) -> Mode {
    match (upgrades::allow_list(up, k), upgrades::flag(up, REST, !listed) || !listed) {
        (false, _) => Mode::Not,
        (true, true) => Mode::First,
        (true, false) => Mode::Only,
    }
}

pub fn set_mode(up: &mut ItemStack, mode: Mode) {
    upgrades::set_flag(up, "isAllowList", mode != Mode::Not);
    upgrades::set_flag(up, REST, mode != Mode::Only);
}

/// Every slot in the order in which it cooks. The slow recipe check comes last, and only when nothing listed can cook.
fn order<'a>(
    host: &'a dyn ServerHost,
    level: LevelRef,
    up: &'a ItemStack,
    k: &'a upgrades::Upgrade,
    slots: &'a [Option<ItemStack>],
) -> impl Iterator<Item = (usize, &'a ItemStack)> + 'a {
    let list: Vec<ItemStack> = upgrades::filters(host, up, k.filters).into_iter().flatten().collect();
    let mode = mode(up, k, !list.is_empty());
    let by_mod = upgrades::match_mod(up);
    let space = move |stack: &ItemStack| contents::item_id(host, stack).split(':').next().unwrap_or("").to_string();
    let hit = move |x: &ItemStack, stack: &ItemStack| !contents::is_unknown(stack) && if by_mod { space(x) == space(stack) } else { x.same_item(stack) };
    let all = move || slots.iter().enumerate().filter_map(|(slot, stack)| Some((slot, stack.as_ref()?)));
    let queue = if mode == Mode::Not { Vec::new() } else { list.clone() };
    let first = queue.into_iter().flat_map(move |x| all().filter(move |(_, stack)| hit(&x, stack)));
    let rest = all().filter(move |(_, stack)| match mode {
        Mode::First => !list.iter().any(|x| hit(x, stack)) && ore_or_food(host, level, stack),
        Mode::Only => false,
        Mode::Not => !contents::is_unknown(stack) && !list.iter().any(|x| hit(x, stack)),
    });
    first.chain(rest)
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
    let on = switches(up);
    let mut bar = None;
    let now = if note == Note::Cooking as u32 {
        bar = Some((counter(up, "sky_elapsed") * 100 / counter(up, "sky_total").max(1)).min(100));
        format!("Cooking {}", fuel::name(&contents::get_str(&data, "sky_input").unwrap_or_default()))
    } else if note == Note::NoFuel as u32 {
        match fuel::names(&on, "or") {
            Some(names) => format!("!No fuel. Put in {names}"),
            None => "!Every fuel is off. Switch one on".into(),
        }
    } else if note == Note::Full as u32 {
        "!No room for the result".into()
    } else {
        "Nothing to cook in the backpack".into()
    };
    let stored = c.slots.iter().flatten().map(|stack| (contents::item_id(host, stack), stack.count()));
    let oven = upgrades::of(host, up).and_then(|u| if let Kind::Smelting(oven) = u.kind { Some(oven) } else { None });
    let Some(oven) = oven else { return (vec![now], bar) };
    let left = (fuel::total(stored, &on) + u64::from(counter(up, "sky_burn_left"))) / u64::from(oven.cost(200));
    let mut lines = vec![now];
    if note != Note::NoFuel as u32 {
        let from = fuel::names(&on, "and").map_or(String::new(), |names| format!(": {names}"));
        lines.push(format!("Fuel for {left} items{from}"));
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

/// The next item to cook, and the storage once it is ready.
struct Job {
    after: Vec<Option<ItemStack>>,
    input: String,
    recipe: String,
    /// In furnace ticks.
    time: u32,
    /// What is left of the burning fuel.
    burn: u32,
}

/// The first stack that can cook with the fuel and the room there is, else what is missing.
#[allow(clippy::too_many_arguments)]
fn pick(
    host: &dyn ServerHost,
    level: LevelRef,
    up: &ItemStack,
    k: &upgrades::Upgrade,
    oven: fuel::Oven,
    ty: &Identifier,
    slots: &[Option<ItemStack>],
    burn: u32,
    mult: f64,
) -> Result<Job, Note> {
    let mut why = Note::Idle;
    let on = switches(up);
    for (slot, st) in order(host, level, up, k, slots) {
        let Some(one) = contents::with_count(st, 1) else { continue };
        let Ok(Some(m)) = level.recipe_for(host, ty, &RecipeInput::Single(one)) else { continue };
        let time = if m.processing_time == 0 { 200 } else { m.processing_time };
        // Reserve input and fuel before inserting output. Charcoal cannot fuel its own recipe.
        let mut after = slots.to_vec();
        after[slot] = st.clone().shrink(1);
        let fuels = after.iter().enumerate().filter_map(|(i, stack)| {
            let stack = stack.as_ref()?;
            Some((i, contents::item_id(host, stack), stack.count()))
        });
        let Some(charge) = fuel::plan(burn, oven.cost(time), fuels, &on) else {
            why = Note::NoFuel;
            continue;
        };
        for (i, count) in charge.take {
            after[i] = after[i].take().and_then(|stack| stack.shrink(count));
        }
        let rest: Vec<ItemStack> = charge.rest.iter().filter_map(|(id, count)| ItemStack::new(host.item_key(&Identifier::parse(id).ok()?)?, *count)).collect();
        let mut products = std::iter::once(&m.output).chain(m.remainders.iter().flatten()).chain(&rest);
        if !products.all(|stack| {
            let limit = upgrades::limit(host, stack, mult);
            contents::insert(&mut after, stack, stack.count(), limit) == stack.count()
        }) {
            why = Note::Full;
            continue;
        }
        return Ok(Job { after, input: contents::item_id(host, st), recipe: m.recipe.to_string(), time, burn: charge.left });
    }
    Err(why)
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
        let Kind::Smelting(oven) = k.kind else {
            continue;
        };
        let mut note = Note::Idle;
        let Ok(ty) = Identifier::parse(oven.kind) else {
            continue;
        };
        let slots = &mut c.contents.slots;
        let mut shift = fuel::Shift { done: 0, left: 20 * oven.speed };
        while shift.left > 0 {
            let burn = counter(up, "sky_burn_left");
            let next = pick(host, level, up, &k, oven, &ty, slots, burn, mult);
            let job = match next {
                Ok(job) => job,
                Err(why) => {
                    note = why;
                    break;
                }
            };
            // Only the item that was begun keeps its progress.
            let begun = contents::get_str(&contents::custom_data(up), "sky_recipe").as_deref() == Some(job.recipe.as_str());
            shift.done = if begun { counter(up, "sky_elapsed") } else { 0 };
            if shift.work(job.time) {
                *slots = job.after;
                progress(up, &job.input, job.time, "", 0, job.burn);
            } else {
                progress(up, &job.input, job.time, &job.recipe, shift.done, burn);
            }
            changed = true;
            note = Note::Cooking;
        }
        if counter(up, NOTE) != note as u32 {
            set_number(up, NOTE, note as u32);
            changed = true;
        }
    }
    changed
}
