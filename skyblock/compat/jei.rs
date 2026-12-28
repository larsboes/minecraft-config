//! What JEI shows beyond the game's own recipe types.
//! - Crafting recipes of a mod's own kind. Horizon hands over neither their ingredients nor their result,
//!   so they are read from the recipe's file. The craft stays the game's, and + fills the grid with clicks.
//! - Pages with chances, such as a tree's drops. Sky Trees lists them in `jei_horizon/pages.json`.
//! - Recipes of machines, the kitchen and the orb.
use super::{Builder, Disp, MAX_ALTS, Rec, Recipe, grid_rec};
use crate::recipes::{Category, Deco, Layout, Registry, Shape, SlotPos, fmt_num};
use crate::transfer::Target;
use mod_api::serde_json::{self, Value};
use mod_api::*;
use std::collections::VecDeque;

/// A crafting recipe with a pattern that Horizon left empty.
pub(super) fn hidden(r: &Recipe) -> bool {
    r.rule.is_none() && r.ingredients.is_empty() && r.results.is_empty() && r.json["pattern"].is_array() && r.json["key"].is_object()
}

/// Every item an ingredient takes: an id, a `#tag`, a list, or an object around one of them.
fn options(b: &mut Builder<'_>, v: &Value, count: u32, out: &mut Vec<Disp>) {
    match v {
        Value::String(id) => {
            let keys: Vec<ItemKey> = match id.strip_prefix('#') {
                Some(tag) => {
                    let tags = b.host.tags();
                    Identifier::parse(tag).ok().and_then(|id| tags.key(&id)).and_then(|tag| tags.items(tag)).unwrap_or_default()
                }
                None => b.key(id).into_iter().collect(),
            };
            let room = MAX_ALTS.saturating_sub(out.len());
            out.extend(keys.into_iter().take(room).map(|item| Disp::plain(item, count)));
        }
        Value::Array(any) => any.iter().for_each(|v| options(b, v, count, out)),
        Value::Object(o) => {
            if let Some(tag) = o.get("tag").and_then(Value::as_str) {
                options(b, &Value::String(format!("#{tag}")), count, out);
            } else if let Some(inner) = ["ingredient", "item", "items", "id"].iter().find_map(|k| o.get(*k)) {
                options(b, inner, count, out);
            }
        }
        _ => {}
    }
}

fn number(v: &Value) -> u32 {
    v["count"].as_u64().and_then(|n| u32::try_from(n).ok()).unwrap_or(1).max(1)
}

fn made(b: &mut Builder<'_>, v: &Value) -> Option<Disp> {
    let item = b.key(v["id"].as_str()?)?;
    Some(Disp::plain(item, number(v)))
}

pub(super) fn display(b: &mut Builder<'_>, cat: usize, r: &Recipe) -> Option<Rec> {
    let mut grid = vec![vec![]; 9];
    for (y, row) in r.json["pattern"].as_array()?.iter().enumerate() {
        for (x, symbol) in row.as_str()?.chars().enumerate() {
            if x >= 3 || y >= 3 {
                return None;
            }
            if symbol == ' ' {
                continue;
            }
            let cell = &mut grid[y * 3 + x];
            options(b, &r.json["key"][symbol.to_string()], 1, cell);
            if cell.is_empty() {
                return None;
            }
        }
    }
    let result = made(b, &r.json["result"])?;
    let rec = grid_rec(cat, r.id.clone(), grid, vec![result], false)?;
    Some(Rec { server_recipe: true, transfer: true, ..rec })
}

/// Fills an open crafting grid with a recipe that the game cannot place by itself. False: not such a recipe.
/// A backpack has its own transfer (`transfer.rs` of this pack) and is no target here.
pub fn fill(host: &mut dyn ClientHost, target: Option<Target>, id: &str, max: bool) -> Result<bool, &'static str> {
    let (wide, own) = match target {
        Some(Target::Crafting3x3) => (3, 10..46),
        Some(Target::Inventory2x2) => (2, 9..45),
        _ => return Ok(false),
    };
    let Some(recipe) = host.recipes_of_type("minecraft:crafting").iter().find(|r| r.id == id && hidden(r)).cloned() else {
        return Ok(false);
    };
    let rec = display(&mut Builder { host: &*host, keys: Default::default() }, 0, &recipe).ok_or("jei_horizon.transfer.failed")?;
    let cells: Vec<(usize, Vec<ItemKey>)> = (0..9)
        .filter(|i| !rec.inputs[*i].is_empty())
        .map(|i| (1 + i / 3 * wide + i % 3, rec.inputs[i].iter().map(|d| d.key).collect()))
        .collect();
    let menu = host.local_player().and_then(|p| p.container_menu(&*host)).ok_or("jei_horizon.transfer.failed")?;
    if matches!(menu.carried(&*host), Some(Some(_))) {
        return Err("jei_horizon.transfer.cursor");
    }
    let full = |host: &dyn ClientHost| (1..=wide * wide).filter(|&slot| matches!(menu.slot(host, slot), Some(Some(_)))).collect::<Vec<_>>();
    let old: Vec<MenuClick> = full(&*host).into_iter().map(|slot| MenuClick::QuickMove { slot }).collect();
    if !old.is_empty() && (!menu.click(host, &old) || !full(&*host).is_empty()) {
        return Err("jei_horizon.transfer.failed");
    }
    let have: Vec<(usize, ItemKey, u32)> = own.filter_map(|slot| menu.slot(&*host, slot)?.map(|s| (slot, s.item(), s.count()))).collect();
    // Without the stack size of an item, its largest stack at hand is a safe limit.
    let most = |item: ItemKey| have.iter().filter(|(_, k, _)| *k == item).map(|(_, _, n)| *n).max().unwrap_or(1);
    let clicks = plan(&cells, &have, most, max).ok_or("jei_horizon.transfer.none")?;
    if menu.click(host, &clicks) { Ok(true) } else { Err("jei_horizon.transfer.failed") }
}

/// The clicks that put one set, or with `max` as many as fit, into the cells. None: something is missing.
fn plan<K: Copy + PartialEq>(cells: &[(usize, Vec<K>)], have: &[(usize, K, u32)], most: impl Fn(K) -> u32, max: bool) -> Option<Vec<MenuClick>> {
    let biggest = if max { have.iter().map(|(_, _, n)| *n).max().unwrap_or(1) } else { 1 };
    (1..=biggest).rev().find_map(|sets| place(cells, have, &most, sets))
}

/// Each cell holds one kind of item. The cell with the fewest choices goes first.
fn place<K: Copy + PartialEq>(cells: &[(usize, Vec<K>)], have: &[(usize, K, u32)], most: &impl Fn(K) -> u32, sets: u32) -> Option<Vec<MenuClick>> {
    let mut left = have.to_vec();
    let mut order: Vec<_> = cells.iter().collect();
    order.sort_by_key(|(_, any)| any.len());
    let mut clicks = Vec::new();
    let click = |slot: usize, button| MenuClick::Pickup { slot: Some(slot), button };
    for (cell, any) in order {
        let count = |k: K| left.iter().filter(|(_, item, _)| *item == k).map(|(_, _, n)| *n).sum::<u32>();
        let item = any.iter().copied().filter(|k| most(*k) >= sets && count(*k) >= sets).max_by_key(|k| count(*k))?;
        let mut need = sets;
        for (slot, _, n) in left.iter_mut().filter(|(_, k, n)| *k == item && *n > 0) {
            if need == 0 {
                break;
            }
            clicks.push(click(*slot, MouseButton::Left));
            if *n <= need {
                clicks.push(click(*cell, MouseButton::Left));
                need -= *n;
                *n = 0;
            } else {
                clicks.extend((0..need).map(|_| click(*cell, MouseButton::Right)));
                clicks.push(click(*slot, MouseButton::Left));
                *n -= need;
                need = 0;
            }
        }
    }
    Some(clicks)
}

/// Up to two inputs in a row, or six in two rows, then an arrow, then each result with a line below it, then a text.
struct Page {
    uid: &'static str,
    title: &'static str,
    icon: &'static str,
    catalysts: &'static [&'static str],
    height: f32,
}

const COLUMNS: usize = 3;
/// Inputs that need a second row, and leave room for fewer columns of results.
const WIDE: usize = 2;
/// Results on one page. The builder splits a longer list.
const MOST: usize = 9;
const ROW: f32 = 29.;

static PAGES: [Page; 36] = [
    Page { uid: "sky_trees:tree", title: "jei_horizon.category.sky_trees.tree", icon: "sky_trees:gold_sapling", catalysts: &["sky_trees:crook", "sky_trees:iron_crook", "sky_trees:diamond_crook"], height: 92. },
    Page { uid: "sky_trees:pot", title: "jei_horizon.category.sky_trees.pot", icon: "sky_trees:tree_pot", catalysts: &["sky_trees:tree_pot"], height: 92. },
    Page { uid: "sky_trees:sieve", title: "jei_horizon.category.sky_trees.sieve", icon: "sky_trees:sieve", catalysts: &["sky_trees:sieve", "sky_trees:auto_sieve"], height: 88. },
    Page { uid: "sky_trees:crucible", title: "block.sky_trees.crucible", icon: "sky_trees:crucible", catalysts: &["sky_trees:crucible"], height: TALL },
    Page { uid: "sky_trees:hammer", title: "jei_horizon.category.sky_trees.hammer", icon: "sky_trees:stone_hammer", catalysts: &["sky_trees:stone_hammer", "sky_trees:iron_hammer", "sky_trees:diamond_hammer", "sky_trees:auto_hammer"], height: 30. },
    machine("mekanism:crushing", "block.mekanism.crusher", "mekanism:crusher", &["mekanism:crusher"]),
    machine("mekanism:enriching", "block.mekanism.enrichment_chamber", "mekanism:enrichment_chamber", &["mekanism:enrichment_chamber"]),
    machine("mekanism:metallurgic_infusing", "block.mekanism.metallurgic_infuser", "mekanism:metallurgic_infuser", &["mekanism:metallurgic_infuser"]),
    machine("mekanism:combining", "block.mekanism.combiner", "mekanism:combiner", &["mekanism:combiner"]),
    machine("mekanism:compressing", "block.mekanism.osmium_compressor", "mekanism:osmium_compressor", &["mekanism:osmium_compressor"]),
    machine("mekanism:purifying", "block.mekanism.purification_chamber", "mekanism:purification_chamber", &["mekanism:purification_chamber"]),
    machine("mekanism:injecting", "block.mekanism.chemical_injection_chamber", "mekanism:chemical_injection_chamber", &["mekanism:chemical_injection_chamber"]),
    machine("mekanism:sawing", "block.mekanism.precision_sawmill", "mekanism:precision_sawmill", &["mekanism:precision_sawmill"]),
    machine("mekanism:separating", "block.mekanism.electrolytic_separator", "mekanism:electrolytic_separator", &["mekanism:electrolytic_separator"]),
    machine("mekanism:oxidizing", "block.mekanism.chemical_oxidizer", "mekanism:chemical_oxidizer", &["mekanism:chemical_oxidizer"]),
    machine("mekanism:dissolution", "block.mekanism.chemical_dissolution_chamber", "mekanism:chemical_dissolution_chamber", &["mekanism:chemical_dissolution_chamber"]),
    machine("mekanism:crystallizing", "block.mekanism.chemical_crystallizer", "mekanism:chemical_crystallizer", &["mekanism:chemical_crystallizer"]),
    machine("mekanism:reaction", "block.mekanism.pressurized_reaction_chamber", "mekanism:pressurized_reaction_chamber", &["mekanism:pressurized_reaction_chamber"]),
    machine("mekanism:nucleosynthesizing", "block.mekanism.antiprotonic_nucleosynthesizer", "mekanism:antiprotonic_nucleosynthesizer", &["mekanism:antiprotonic_nucleosynthesizer"]),
    machine("farmersdelight:cooking", "block.farmersdelight.cooking_pot", "farmersdelight:cooking_pot", &["farmersdelight:cooking_pot"]),
    machine("farmersdelight:cutting", "block.farmersdelight.cutting_board", "farmersdelight:cutting_board", &["farmersdelight:cutting_board"]),
    machine("powah:energizing", "block.powah.energizing_orb", "powah:energizing_orb", &["powah:energizing_orb"]),
    machine("ae2:transform", "jei_horizon.category.sky_trees.water", "minecraft:water_bucket", &["minecraft:water_bucket"]),
    Page { uid: "sky_trees:inscriber", title: "block.ae2.inscriber", icon: "ae2:inscriber", catalysts: &["ae2:inscriber"], height: TALL },
    Page { uid: "sky_trees:charger", title: "block.ae2.charger", icon: "ae2:charger", catalysts: &["ae2:charger"], height: 30. },
    machine("energizedpower:alloy_furnace", "block.energizedpower.alloy_furnace", "energizedpower:alloy_furnace", &["energizedpower:alloy_furnace"]),
    machine("energizedpower:assembling_machine", "block.energizedpower.assembling_machine", "energizedpower:assembling_machine", &["energizedpower:assembling_machine"]),
    machine("energizedpower:charger", "block.energizedpower.charger", "energizedpower:charger", &["energizedpower:charger"]),
    machine("energizedpower:compressor", "block.energizedpower.compressor", "energizedpower:compressor", &["energizedpower:compressor"]),
    machine("energizedpower:crusher", "block.energizedpower.crusher", "energizedpower:crusher", &["energizedpower:crusher"]),
    machine("energizedpower:crystal_growth_chamber", "block.energizedpower.crystal_growth_chamber", "energizedpower:crystal_growth_chamber", &["energizedpower:crystal_growth_chamber"]),
    machine("energizedpower:energizer", "block.energizedpower.energizer", "energizedpower:energizer", &["energizedpower:energizer"]),
    machine("energizedpower:metal_press", "block.energizedpower.metal_press", "energizedpower:metal_press", &["energizedpower:metal_press"]),
    machine("energizedpower:plant_growth_chamber", "block.energizedpower.plant_growth_chamber", "energizedpower:plant_growth_chamber", &["energizedpower:plant_growth_chamber"]),
    machine("energizedpower:pulverizer", "block.energizedpower.pulverizer", "energizedpower:pulverizer", &["energizedpower:pulverizer"]),
    machine("energizedpower:sawmill", "block.energizedpower.sawmill", "energizedpower:sawmill", &["energizedpower:sawmill"]),
];
/// Room for two rows and two lines of text.
const TALL: f32 = 62.;

const fn machine(uid: &'static str, title: &'static str, icon: &'static str, catalysts: &'static [&'static str]) -> Page {
    Page { uid, title, icon, catalysts, height: TALL }
}

struct Shown(&'static Page);

impl Category for Shown {
    fn uid(&self) -> &'static str {
        self.0.uid
    }
    fn title_key(&self) -> &'static str {
        self.0.title
    }
    fn icon(&self) -> &'static str {
        self.0.icon
    }
    fn catalysts(&self) -> &'static [&'static str] {
        self.0.catalysts
    }
    fn size(&self) -> (f32, f32) {
        (160., self.0.height)
    }
    /// `text` holds one line for each result, then the text below them.
    fn layout(&self, shape: &Shape) -> Layout {
        let slot = |x: f32, y: f32| SlotPos { x, y, big: false };
        let wide = shape.inputs > WIDE;
        let (row, start, columns) = if wide { (3, 80., 2) } else { (WIDE, 62., COLUMNS) };
        let mut decos = vec![Deco::Arrow { x: start - 25., y: 1., progress_ticks: None }];
        let outputs: Vec<_> = (0..shape.outputs).map(|i| slot(start + (i % columns) as f32 * 34., (i / columns) as f32 * ROW)).collect();
        let mut lines = shape.text.as_deref().unwrap_or_default().split('\n');
        for (at, line) in outputs.iter().zip(&mut lines) {
            // An argument, because a percent sign in a key would read as a placeholder.
            decos.push(Deco::Label { x: at.x, y: at.y + 19., key: "%s", args: vec![line.to_string()], right: false });
        }
        let note = lines.collect::<Vec<_>>().join("\n");
        if !note.is_empty() {
            // A line below the results needs room only if there is one.
            let last = if decos[1..].iter().all(|d| matches!(d, Deco::Label { args, .. } if args[0].is_empty())) { 20. } else { ROW + 2. };
            let y = (shape.outputs.div_ceil(columns).max(1) - 1) as f32 * ROW + last;
            let y = if shape.inputs > row { y.max(38.) } else { y };
            decos.push(Deco::Paragraph { x: 0., y, w: 160., key: note });
        }
        Layout { inputs: (0..shape.inputs).map(|i| slot((i % row) as f32 * 18., (i / row) as f32 * 18.)).collect(), outputs, decos }
    }
}

/// The categories of this mod, then ours.
pub fn registry() -> Registry {
    let mut all = Registry::vanilla();
    for page in &PAGES {
        all.register(Box::new(Shown(page)));
    }
    all
}

/// Work that is left before the pages are complete. Done in slices, so no frame waits for all of it.
pub(super) enum Job {
    Load(&'static str),
    Machine(usize, Recipe),
    Page(Value),
}

pub(super) fn jobs(host: &dyn ClientHost) -> VecDeque<Job> {
    let file = Identifier::parse("sky_trees:jei_horizon/pages.json").ok().and_then(|id| host.resource(PackType::ClientResources, &id));
    let pages: Vec<Value> = file.and_then(|bytes| serde_json::from_slice(&bytes).ok()).unwrap_or_default();
    let machines = PAGES.iter().map(|p| p.uid).filter(|uid| !uid.starts_with("sky_trees:"));
    pages.into_iter().map(Job::Page).chain(machines.map(Job::Load)).collect()
}

pub(super) fn run(b: &mut Builder<'_>, reg: &Registry, job: Job, left: &mut VecDeque<Job>) -> Vec<Rec> {
    match job {
        Job::Load(uid) => {
            if let Some(cat) = reg.index(uid) {
                left.extend(b.host.recipes_of_type(uid).iter().map(|r| Job::Machine(cat, r.clone())));
            }
            Vec::new()
        }
        Job::Machine(cat, r) => process(b, cat, &r).into_iter().collect(),
        Job::Page(page) => chances(b, reg, &page),
    }
}

/// A page's results without the items of mods that are not installed, on as many pages as they need.
fn chances(b: &mut Builder<'_>, reg: &Registry, page: &Value) -> Vec<Rec> {
    let list = |name: &str| page[name].as_array().map(Vec::as_slice).unwrap_or_default();
    let (Some(cat), Some(id)) = (page["cat"].as_str().and_then(|uid| reg.index(uid)), page["id"].as_str()) else {
        return Vec::new();
    };
    let inputs: Vec<Vec<Disp>> = list("in").iter().map(|v| single(b, v, 1)).filter(|any| !any.is_empty()).collect();
    let results: Vec<(Disp, &str)> = list("out").iter().filter_map(|v| Some((made(b, v)?, v["says"].as_str().unwrap_or_default()))).collect();
    let note = page["note"].as_str().unwrap_or_default();
    let several = results.len() > MOST;
    let pages = results.chunks(MOST).enumerate().map(|(n, some)| {
        let id = if several { format!("{id}#{n}") } else { id.to_string() };
        record(cat, id, inputs.clone(), some.iter().map(|(d, says)| (d.clone(), says.to_string())).collect(), note)
    });
    pages.collect()
}

fn single(b: &mut Builder<'_>, v: &Value, count: u32) -> Vec<Disp> {
    let mut any = Vec::new();
    options(b, v, count, &mut any);
    any
}

/// The name of a chemical or fluid, and how much: `300 mB Ethene`.
fn amount(b: &Builder<'_>, v: &Value) -> Option<String> {
    let id = v.get("ingredient").or_else(|| v.get("id"))?.as_str()?;
    let (space, path) = id.trim_start_matches('#').split_once(':')?;
    let key = format!("chemical.{space}.{path}");
    let name = match crate::tr(b.host, &key, &[]) {
        name if name != key => name,
        _ => path.replace('_', " "),
    };
    Some(format!("{} mB {name}", v["amount"].as_u64()?))
}

/// A result with what stands below it: its chance, or how many on average.
fn yields(b: &mut Builder<'_>, v: &Value) -> Option<(Disp, String)> {
    let chances: f64 = v["percentages"].as_array().map(|all| all.iter().filter_map(Value::as_f64).sum()).unwrap_or(1.);
    let says = if let Some(chance) = v["chance"].as_f64() {
        format!("{} %", fmt_num(chance as f32 * 100.))
    } else if chances < 1. {
        format!("{} %", fmt_num(chances as f32 * 100.))
    } else if chances > 1. {
        format!("{chances:.1} each")
    } else {
        String::new()
    };
    let item = if v["result"].is_object() { &v["result"] } else { v };
    Some((made(b, item)?, says))
}

fn process(b: &mut Builder<'_>, cat: usize, r: &Recipe) -> Option<Rec> {
    let json = &r.json;
    let mut inputs: Vec<Vec<Disp>> = Vec::new();
    let mut needs = Vec::new();
    let mut gives = Vec::new();
    let several = json["ingredients"].as_array().into_iter().flatten();
    let named = ["input", "main_input", "item_input", "extra_input", "ingredient", "pressMold"].iter().filter_map(|k| json.get(*k));
    for v in several.chain(named) {
        if v["amount"].is_u64() {
            needs.extend(amount(b, v));
            // The bucket stands for a fluid, so its uses lead here.
            if let Some(fluid) = v["ingredient"].as_str().and_then(|id| id.strip_prefix("#c:")) {
                let bucket = single(b, &Value::String(format!("#c:buckets/{fluid}")), 1);
                inputs.extend((!bucket.is_empty()).then_some(bucket));
            }
            continue;
        }
        let any = single(b, v, number(v));
        if any.is_empty() {
            return None;
        }
        // The same item again is one slot with a higher number.
        match inputs.iter_mut().find(|old| old.iter().map(|d| d.key).eq(any.iter().map(|d| d.key))) {
            Some(old) => old.iter_mut().zip(&any).for_each(|(d, more)| d.count += more.count),
            None => inputs.push(any),
        }
    }
    for v in ["chemical_input", "fluid_input", "fluid"].iter().filter_map(|k| json.get(*k)) {
        let each = if *v == json["chemical_input"] && json["per_tick_usage"].as_bool() == Some(true) { " each tick" } else { "" };
        needs.extend(amount(b, v).map(|text| text + each));
    }
    if let Some(bowl) = json["container"]["id"].as_str().and_then(|id| b.key(id)) {
        inputs.push(vec![Disp::plain(bowl, 1)]);
    }
    if json["tool"].is_object() || json["tool"].is_string() {
        needs.push(tool(&json["tool"]).into());
    }
    if let Some(energy) = json["energy"].as_u64() {
        needs.push(format!("{energy} FE"));
    }
    let mut results = Vec::new();
    for v in ["output", "main_output", "result", "results", "secondaryResult"].iter().filter_map(|k| json.get(*k)) {
        match v {
            Value::Array(all) => results.extend(all.iter().filter_map(|v| yields(b, v))),
            v if v["amount"].is_u64() => gives.extend(amount(b, v)),
            v if v["id"].is_string() || v["result"].is_object() => results.extend(yields(b, v)),
            v => {
                results.extend(yields(b, &v["item"]));
                gives.extend(["left", "right", "chemical"].iter().filter_map(|k| amount(b, &v[*k])));
            }
        }
    }
    if let Some((extra, _)) = json.get("secondary_output").and_then(|v| yields(b, v)) {
        let chance = json["secondary_chance"].as_f64().unwrap_or(1.) as f32;
        results.push((extra, format!("{} %", fmt_num(chance * 100.))));
    }
    if inputs.len() > 6 || inputs.is_empty() && results.is_empty() || results.is_empty() && gives.is_empty() {
        return None;
    }
    let line = |word: &str, list: &[String]| (!list.is_empty()).then(|| format!("{word} {}.", list.join(", ")));
    let note: Vec<String> = line("Needs", &needs).into_iter().chain(line("Gives", &gives)).collect();
    Some(record(cat, r.id.clone(), inputs, results, &note.join(" ")))
}

/// What to use on a cutting board.
fn tool(v: &Value) -> &'static str {
    match v["action"].as_str().or(v.as_str()).unwrap_or_default() {
        "axe_dig" | "axe_strip" => "an axe",
        "pickaxe_dig" => "a pickaxe",
        "shovel_dig" => "a shovel",
        "#c:shears" => "shears",
        _ => "a knife",
    }
}

fn record(cat: usize, id: String, inputs: Vec<Vec<Disp>>, results: Vec<(Disp, String)>, note: &str) -> Rec {
    let mut text: Vec<&str> = results.iter().map(|(_, says)| says.as_str()).collect();
    text.push(note);
    let shape = Shape { inputs: inputs.len(), outputs: results.len(), text: Some(text.join("\n")), ..Default::default() };
    let outputs = results.into_iter().map(|(d, _)| vec![d]).collect();
    Rec { server_recipe: false, tags: Vec::new(), cat, id, inputs, outputs, shape, transfer: false }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn every_page_fits() {
        assert_eq!(registry().len(), Registry::vanilla().len() + PAGES.len());
        for page in &PAGES {
            let most = if !page.uid.starts_with("sky_trees:") || page.height == TALL {
                2
            } else if page.uid.ends_with("sieve") {
                MOST
            } else if page.uid.ends_with("hammer") || page.uid.ends_with("charger") {
                1
            } else {
                6
            };
            let shape = Shape { inputs: 2, outputs: most, text: Some("4.5 %\n".repeat(most)), ..Default::default() };
            let plan = Shown(page).layout(&shape);
            let (width, height) = Shown(page).size();
            assert!(plan.outputs.iter().all(|s| s.x + 18. <= width && s.y + 28. <= height));
            assert_eq!(plan.decos.len(), 1 + most);
        }
    }

    #[test]
    fn six_inputs_leave_room_for_the_text() {
        let shape = Shape { inputs: 6, outputs: 1, text: Some("\nNeeds 120000 FE.".into()), ..Default::default() };
        let plan = Shown(&PAGES[4]).layout(&shape);
        assert!(plan.inputs.iter().all(|s| s.x + 18. < plan.outputs[0].x - 24. && s.y + 18. <= 36.));
        assert!(matches!(plan.decos.last(), Some(Deco::Paragraph { y, .. }) if *y == 38.));
    }

    #[test]
    fn clicks_fill_the_grid() {
        use MouseButton::{Left, Right};
        let click = |slot, button| MenuClick::Pickup { slot: Some(slot), button };
        let cells = [(1, vec!['a', 'b']), (2, vec!['a'])];
        // The choosy cell gets the only `a`.
        let one = plan(&cells, &[(10, 'a', 1), (11, 'b', 5)], |_| 64, false).unwrap();
        assert_eq!(one, [click(10, Left), click(2, Left), click(11, Left), click(1, Right), click(11, Left)]);
        assert!(plan(&cells, &[(11, 'b', 5)], |_| 64, true).is_none());
        // Three sets: a split stack, and no more than the smaller pile allows.
        let all = plan(&cells, &[(10, 'a', 2), (12, 'a', 1), (11, 'b', 9)], |_| 64, true).unwrap();
        assert_eq!(all.iter().filter(|c| **c == click(1, Right)).count(), 3);
        assert_eq!(all[..4], [click(10, Left), click(2, Left), click(12, Left), click(2, Left)]);
        // An item that does not stack goes in once.
        assert!(plan(&[(1, vec!['t'])], &[(10, 't', 1), (11, 't', 1)], |_| 1, true).unwrap().len() == 2);
    }

    #[test]
    fn the_text_comes_after_the_lines() {
        let shape = Shape { inputs: 1, outputs: 2, text: Some("a\n\nnote".into()), ..Default::default() };
        let plan = Shown(&PAGES[0]).layout(&shape);
        assert!(matches!(plan.decos.last(), Some(Deco::Paragraph { key: text, y, .. }) if text == "note" && *y == ROW + 2.));
    }
}
