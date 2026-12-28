//! What JEI shows beyond the game's own recipe types.
//! - Crafting recipes of a mod's own kind. Horizon hands over neither their ingredients nor their result,
//!   so they are read from the recipe's file. This only shows them. The craft stays the game's.
//! - Pages with chances, such as a tree's drops. Sky Trees lists them in `jei_horizon/pages.json`.
//! - Mekanism's machines.
use super::{Builder, Disp, MAX_ALTS, Rec, Recipe, grid_rec};
use crate::recipes::{Category, Deco, Layout, Registry, Shape, SlotPos, fmt_num};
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
    // `transfer` stays off: the crafting table cannot place these. The backpack can (`transfer.rs`).
    let rec = grid_rec(cat, r.id.clone(), grid, vec![result], false)?;
    Some(Rec { server_recipe: true, ..rec })
}

/// Up to two inputs, an arrow, then each result with a line below it, then a text.
struct Page {
    uid: &'static str,
    title: &'static str,
    icon: &'static str,
    catalysts: &'static [&'static str],
    height: f32,
}

const COLUMNS: usize = 3;
/// Results on one page. The builder splits a longer list.
const MOST: usize = 9;
const ROW: f32 = 29.;

static PAGES: [Page; 12] = [
    Page { uid: "sky_trees:tree", title: "jei_horizon.category.sky_trees.tree", icon: "sky_trees:gold_sapling", catalysts: &["sky_trees:crook", "sky_trees:iron_crook", "sky_trees:diamond_crook"], height: 92. },
    Page { uid: "sky_trees:pot", title: "jei_horizon.category.sky_trees.pot", icon: "sky_trees:tree_pot", catalysts: &["sky_trees:tree_pot"], height: 92. },
    Page { uid: "sky_trees:sieve", title: "jei_horizon.category.sky_trees.sieve", icon: "sky_trees:sieve", catalysts: &["sky_trees:sieve", "sky_trees:auto_sieve"], height: 88. },
    Page { uid: "sky_trees:hammer", title: "jei_horizon.category.sky_trees.hammer", icon: "sky_trees:stone_hammer", catalysts: &["sky_trees:stone_hammer", "sky_trees:iron_hammer", "sky_trees:diamond_hammer", "sky_trees:auto_hammer"], height: 30. },
    machine("mekanism:crushing", "block.mekanism.crusher", "mekanism:crusher", &["mekanism:crusher"]),
    machine("mekanism:enriching", "block.mekanism.enrichment_chamber", "mekanism:enrichment_chamber", &["mekanism:enrichment_chamber"]),
    machine("mekanism:metallurgic_infusing", "block.mekanism.metallurgic_infuser", "mekanism:metallurgic_infuser", &["mekanism:metallurgic_infuser"]),
    machine("mekanism:combining", "block.mekanism.combiner", "mekanism:combiner", &["mekanism:combiner"]),
    machine("mekanism:compressing", "block.mekanism.osmium_compressor", "mekanism:osmium_compressor", &["mekanism:osmium_compressor"]),
    machine("mekanism:purifying", "block.mekanism.purification_chamber", "mekanism:purification_chamber", &["mekanism:purification_chamber"]),
    machine("mekanism:injecting", "block.mekanism.chemical_injection_chamber", "mekanism:chemical_injection_chamber", &["mekanism:chemical_injection_chamber"]),
    machine("mekanism:sawing", "block.mekanism.precision_sawmill", "mekanism:precision_sawmill", &["mekanism:precision_sawmill"]),
];

const fn machine(uid: &'static str, title: &'static str, icon: &'static str, catalysts: &'static [&'static str]) -> Page {
    Page { uid, title, icon, catalysts, height: 44. }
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
        let mut decos = vec![Deco::Arrow { x: 37., y: 1., progress_ticks: None }];
        let outputs: Vec<_> = (0..shape.outputs).map(|i| slot(62. + (i % COLUMNS) as f32 * 34., (i / COLUMNS) as f32 * ROW)).collect();
        let mut lines = shape.text.as_deref().unwrap_or_default().split('\n');
        for (at, line) in outputs.iter().zip(&mut lines) {
            // An argument, because a percent sign in a key would read as a placeholder.
            decos.push(Deco::Label { x: at.x, y: at.y + 19., key: "%s", args: vec![line.to_string()], right: false });
        }
        let note = lines.collect::<Vec<_>>().join("\n");
        if !note.is_empty() {
            let y = (shape.outputs.div_ceil(COLUMNS) as f32 * ROW + 2.).max(20.);
            decos.push(Deco::Paragraph { x: 0., y, w: 160., key: note });
        }
        Layout { inputs: (0..shape.inputs).map(|i| slot(i as f32 * 18., 0.)).collect(), outputs, decos }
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
    let machines = PAGES.iter().map(|p| p.uid).filter(|uid| uid.starts_with("mekanism:"));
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

fn process(b: &mut Builder<'_>, cat: usize, r: &Recipe) -> Option<Rec> {
    let mut inputs = Vec::new();
    for v in ["input", "main_input", "item_input", "extra_input"].iter().filter_map(|k| r.json.get(*k)) {
        let any = single(b, v, number(v));
        if any.is_empty() {
            return None;
        }
        inputs.push(any);
    }
    let main = r.json.get("output").or_else(|| r.json.get("main_output"));
    let mut results: Vec<(Disp, String)> = main.and_then(|v| made(b, v)).map(|d| (d, String::new())).into_iter().collect();
    if let Some(extra) = r.json.get("secondary_output").and_then(|v| made(b, v)) {
        let chance = r.json["secondary_chance"].as_f64().unwrap_or(1.) as f32;
        results.push((extra, format!("{} %", fmt_num(chance * 100.))));
    }
    let chemical = r.json["chemical_input"]["ingredient"].as_str().map(|id| {
        let path = id.rsplit([':', '/']).next().unwrap_or(id).replace('_', " ");
        let each = if r.json["per_tick_usage"].as_bool() == Some(true) { " each tick" } else { "" };
        format!("Needs {} mB {path}{each}", r.json["chemical_input"]["amount"])
    });
    if inputs.is_empty() || results.is_empty() {
        return None;
    }
    Some(record(cat, r.id.clone(), inputs, results, &chemical.unwrap_or_default()))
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
            let most = if page.uid.starts_with("mekanism:") {
                2
            } else if page.uid.ends_with("sieve") {
                MOST
            } else if page.uid.ends_with("hammer") {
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
    fn the_text_comes_after_the_lines() {
        let shape = Shape { inputs: 1, outputs: 2, text: Some("a\n\nnote".into()), ..Default::default() };
        let plan = Shown(&PAGES[0]).layout(&shape);
        assert!(matches!(plan.decos.last(), Some(Deco::Paragraph { key: text, y, .. }) if text == "note" && *y == ROW + 2.));
    }
}
