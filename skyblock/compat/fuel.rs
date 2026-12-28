//! Plan a whole cook before charging the backpack. Only fuels that are switched on burn, so nothing else is lost.

/// What a cooking upgrade does: its recipes, how many times as fast as a furnace, and its fuel in percent of one.
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Oven {
    pub kind: &'static str,
    pub speed: u32,
    pub fuel: u32,
}

include!("furnaces.generated.rs");

pub fn oven(path: &str) -> Option<Oven> {
    let plain = |kind, speed| Some(Oven { kind, speed, fuel: 100 });
    match path.strip_prefix("auto_").unwrap_or(path) {
        "smelting_upgrade" => plain("minecraft:smelting", 1),
        "smoking_upgrade" => plain("minecraft:smoking", 2),
        "blasting_upgrade" => plain("minecraft:blasting", 2),
        path => FURNACES.iter().find(|(id, _)| *id == path).map(|(_, oven)| *oven),
    }
}

impl Oven {
    /// The burn time that a recipe of `time` furnace ticks takes.
    pub fn cost(&self, time: u32) -> u32 {
        (time * self.fuel).div_ceil(100).max(1)
    }

    /// How far one piece of a fuel goes, for items of the usual cooking time.
    pub fn reach(&self, fuel: &Fuel) -> String {
        let cost = self.cost(200);
        match fuel.burn / cost {
            0 => format!("One item takes {}", cost.div_ceil(fuel.burn)),
            1 => "One cooks 1 item".into(),
            n => format!("One cooks {n} items"),
        }
    }
}

/// One second of cooking, in furnace ticks. Progress on an item carries over to the next second.
pub struct Shift {
    pub done: u32,
    pub left: u32,
}

impl Shift {
    /// Works on an item of `time`. True when it is finished, and then the next one starts from nothing.
    pub fn work(&mut self, time: u32) -> bool {
        let used = self.left.min(time.saturating_sub(self.done));
        self.left -= used;
        self.done += used;
        let ready = self.done >= time;
        if ready {
            self.done = 0;
        }
        ready
    }
}

/// A fuel with its own switch on the upgrade's page.
pub struct Fuel {
    pub name: &'static str,
    /// Where the upgrade keeps the switch.
    pub key: &'static str,
    /// Coal is on from the start. The others can be building blocks.
    pub on: bool,
    pub icon: &'static str,
    /// How long one burns, in furnace ticks. A furnace takes no leaves, so theirs is a choice.
    pub burn: u32,
    /// What stays of one.
    pub rest: Option<&'static str>,
}

/// The weakest burn first, so that leaves go before coal.
pub const FUELS: [Fuel; 4] = [
    Fuel { name: "leaves", key: "skyBurnLeaves", on: false, icon: "minecraft:oak_leaves", burn: 100, rest: None },
    Fuel { name: "wood", key: "skyBurnWood", on: false, icon: "minecraft:oak_log", burn: 300, rest: None },
    Fuel { name: "coal", key: "skyBurnCoal", on: true, icon: "minecraft:coal", burn: 1600, rest: None },
    Fuel { name: "lava", key: "skyBurnLava", on: false, icon: "minecraft:lava_bucket", burn: 20_000, rest: Some("minecraft:bucket") },
];

/// Which of `FUELS` an upgrade burns.
pub type Switches = [bool; FUELS.len()];

/// The place in `FUELS` of an item, whether it is switched on or not.
pub fn kind(id: &str) -> Option<usize> {
    let path = id.split_once(':').map_or(id, |(_, path)| path);
    // Wood of the Nether does not burn. Its logs are called stems.
    let nether = path.contains("crimson_") || path.contains("warped_");
    match id {
        "minecraft:coal" | "minecraft:charcoal" => Some(2),
        "minecraft:lava_bucket" => Some(3),
        _ if path.ends_with("_leaves") => Some(0),
        _ if !nether && ["_log", "_wood", "_planks"].iter().any(|end| path.ends_with(end)) => Some(1),
        _ => None,
    }
}

fn lit(id: &str, on: &Switches) -> Option<usize> {
    kind(id).filter(|kind| on[*kind])
}

/// How long all of the fuel burns, in ticks.
pub fn total(stacks: impl Iterator<Item = (String, u32)>, on: &Switches) -> u64 {
    stacks.filter_map(|(id, count)| Some(u64::from(FUELS[lit(&id, on)?].burn) * u64::from(count))).sum()
}

/// The fuels that are on: "leaves, wood or coal".
pub fn names(on: &Switches, last: &str) -> Option<String> {
    let names: Vec<&str> = FUELS.iter().zip(on).filter(|(_, on)| **on).map(|(fuel, _)| fuel.name).collect();
    let (end, rest) = names.split_last()?;
    Some(if rest.is_empty() { end.to_string() } else { format!("{} {last} {end}", rest.join(", ")) })
}

/// What an upgrade without a list cooks besides food: ores as they are mined. Tools stay whole.
pub fn raw(id: &str) -> bool {
    let path = id.split_once(':').map_or(id, |(_, path)| path);
    path.starts_with("raw_") || path.ends_with("_raw") || path.ends_with("_ore")
}

/// `minecraft:raw_iron` as "Raw Iron".
pub fn name(id: &str) -> String {
    let path = id.split_once(':').map_or(id, |(_, path)| path);
    let words = path.split('_').map(|word| {
        let mut letters = word.chars();
        letters.next().map_or(String::new(), |first| first.to_uppercase().chain(letters).collect())
    });
    words.collect::<Vec<_>>().join(" ")
}

#[derive(Debug, PartialEq)]
pub struct Charge {
    pub left: u32,
    /// Slots, and how many go from each.
    pub take: Vec<(usize, u32)>,
    /// What stays of the fuel, such as empty buckets.
    pub rest: Vec<(&'static str, u32)>,
}

/// The caller has reserved one input and has not inserted the output yet.
pub fn plan(
    mut burn: u32,
    cost: u32,
    stacks: impl Iterator<Item = (usize, String, u32)>,
    on: &Switches,
) -> Option<Charge> {
    let (mut take, mut rest) = (Vec::new(), Vec::new());
    let mut fuels: Vec<_> = stacks.filter_map(|(slot, id, count)| Some((lit(&id, on)?, slot, count))).collect();
    fuels.sort_by_key(|(kind, ..)| *kind);
    for (kind, slot, count) in fuels {
        if burn >= cost {
            break;
        }
        let fuel = &FUELS[kind];
        let used = count.min((cost - burn).div_ceil(fuel.burn));
        take.push((slot, used));
        rest.extend(fuel.rest.map(|id| (id, used)));
        burn += used * fuel.burn;
    }
    Some(Charge {
        left: burn.checked_sub(cost)?,
        take,
        rest,
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    const COAL: Switches = [false, false, true, false];

    #[test]
    fn recipes() {
        assert_eq!(oven("smelting_upgrade"), Some(Oven { kind: "minecraft:smelting", speed: 1, fuel: 100 }));
        assert_eq!(oven("auto_smoking_upgrade"), Some(Oven { kind: "minecraft:smoking", speed: 2, fuel: 100 }));
        assert_eq!(oven("blasting_upgrade"), Some(Oven { kind: "minecraft:blasting", speed: 2, fuel: 100 }));
        let plain = oven("smelting_upgrade").unwrap();
        assert_eq!(FUELS.each_ref().map(|fuel| plain.reach(fuel)), ["One item takes 2", "One cooks 1 item", "One cooks 8 items", "One cooks 100 items"]);
        assert_eq!(oven("magnet_upgrade"), None);
    }

    #[test]
    fn each_furnace_is_faster_and_burns_less() {
        let mut last = oven("smelting_upgrade").unwrap();
        for (id, _) in FURNACES {
            let next = oven(id).unwrap();
            assert!(next.speed > last.speed && next.cost(200) < last.cost(200), "{id}");
            last = next;
        }
    }

    #[test]
    fn a_fast_furnace_finishes_several_items_in_a_second() {
        let count = |speed: u32, seconds: u32| {
            let (mut done, mut items) = (0, 0);
            for _ in 0..seconds {
                let mut shift = Shift { done, left: 20 * speed };
                while shift.left > 0 {
                    items += u32::from(shift.work(200));
                }
                done = shift.done;
            }
            items
        };
        assert_eq!([1, 2, 16].map(|speed| count(speed, 10)), [1, 2, 16]);
        assert_eq!(count(16, 1), 1);
        // An item that was almost ready costs only the rest.
        let mut shift = Shift { done: 190, left: 20 };
        assert!(shift.work(200) && shift.left == 10 && shift.done == 0);
    }

    #[test]
    fn burns_only_what_is_switched_on() {
        let others = ["oak_log", "oak_planks", "oak_leaves", "stick", "blaze_rod", "coal_block", "lava_bucket"];
        let bag = others.iter().enumerate().map(|(slot, id)| (slot, format!("minecraft:{id}"), 64));
        assert_eq!(plan(0, 200, bag, &COAL), None);
        assert_eq!(COAL, FUELS.each_ref().map(|fuel| fuel.on));
        // A long cook takes from both stacks.
        let both = [(3, "minecraft:charcoal".into(), 1), (5, "minecraft:coal".into(), 4)];
        assert_eq!(plan(0, 2000, both.into_iter(), &COAL).unwrap(), Charge { left: 1200, take: vec![(3, 1), (5, 1)], rest: vec![] });
    }

    #[test]
    fn sorts_items_into_fuels() {
        for (icon, at) in FUELS.iter().map(|fuel| fuel.icon).zip(0..) {
            assert_eq!(kind(icon), Some(at), "{icon}");
        }
        assert_eq!(kind("sky_trees:iron_leaves"), Some(0));
        assert_eq!(kind("minecraft:stripped_birch_wood"), Some(1));
        for id in ["minecraft:crimson_planks", "minecraft:warped_stem", "example:coal", "sky_trees:oak_sapling", "minecraft:wooden_pickaxe"] {
            assert_eq!(kind(id), None, "{id}");
        }
    }

    #[test]
    fn weak_fuel_goes_first_and_lava_leaves_a_bucket() {
        let bag = || [(0, "minecraft:lava_bucket".into(), 1), (1, "minecraft:coal".into(), 3), (2, "sky_trees:iron_leaves".into(), 3)].into_iter();
        assert_eq!(plan(0, 200, bag(), &[true; 4]).unwrap(), Charge { left: 0, take: vec![(2, 2)], rest: vec![] });
        assert_eq!(plan(0, 400, bag(), &[true; 4]).unwrap(), Charge { left: 1500, take: vec![(2, 3), (1, 1)], rest: vec![] });
        let lava = [false, false, false, true];
        assert_eq!(plan(0, 200, bag(), &lava).unwrap(), Charge { left: 19_800, take: vec![(0, 1)], rest: vec![("minecraft:bucket", 1)] });
        assert_eq!(names(&[true, true, true, false], "or").unwrap(), "leaves, wood or coal");
        assert_eq!(names(&COAL, "or").unwrap(), "coal");
        assert_eq!(names(&[false; 4], "or"), None);
    }

    #[test]
    fn cooks_ores_but_no_tools_without_a_list() {
        assert!(["minecraft:raw_iron", "powah:uraninite_raw", "minecraft:deepslate_gold_ore"].into_iter().all(raw));
        assert!(!["minecraft:iron_pickaxe", "minecraft:cobblestone", "minecraft:oak_log"].into_iter().any(raw));
        assert_eq!(name("minecraft:raw_iron"), "Raw Iron");
        let bag = [("minecraft:coal".into(), 2), ("minecraft:oak_log".into(), 9)];
        assert_eq!(total(bag.into_iter(), &COAL), 3200);
    }

    #[test]
    fn skip_other_fuel_and_keep_change() {
        let bag = [
            (0, "minecraft:oak_log".into(), 8),
            (2, "minecraft:blaze_rod".into(), 1),
            (1, "minecraft:coal".into(), 3),
        ];
        let paid = plan(0, 200, bag.into_iter(), &COAL).unwrap();
        assert_eq!(
            paid,
            Charge {
                left: 1400,
                take: vec![(1, 1)],
                rest: vec![]
            }
        );
        assert_eq!(
            plan(paid.left, 200, std::iter::empty(), &COAL).unwrap().left,
            1200
        );
        assert_eq!(plan(0, 200, std::iter::empty(), &COAL), None);
    }
}
