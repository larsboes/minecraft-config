//! Plan a whole cook before charging the backpack. Only coal and charcoal burn, so nothing else is lost.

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

    /// How many items of the usual cooking time one coal cooks.
    pub fn per_coal(&self) -> u32 {
        BURN / self.cost(200)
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

/// How long one coal or charcoal burns, in ticks.
const BURN: u32 = 1600;

pub fn burns(id: &str) -> bool {
    matches!(id, "minecraft:coal" | "minecraft:charcoal")
}

/// How long all of the fuel burns, in ticks.
pub fn total(stacks: impl Iterator<Item = (String, u32)>) -> u64 {
    stacks.filter(|(id, _)| burns(id)).map(|(_, count)| u64::from(BURN) * u64::from(count)).sum()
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
    pub take: Vec<(usize, u32)>,
}

/// The caller has reserved one input and has not inserted the output yet.
pub fn plan(
    mut burn: u32,
    cost: u32,
    stacks: impl Iterator<Item = (usize, String, u32)>,
) -> Option<Charge> {
    let mut take = Vec::new();
    for (slot, _, count) in stacks.filter(|(_, id, _)| burns(id)) {
        if burn >= cost {
            break;
        }
        let used = count.min((cost - burn).div_ceil(BURN));
        take.push((slot, used));
        burn += used * BURN;
    }
    Some(Charge {
        left: burn.checked_sub(cost)?,
        take,
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn recipes() {
        assert_eq!(oven("smelting_upgrade"), Some(Oven { kind: "minecraft:smelting", speed: 1, fuel: 100 }));
        assert_eq!(oven("auto_smoking_upgrade"), Some(Oven { kind: "minecraft:smoking", speed: 2, fuel: 100 }));
        assert_eq!(oven("blasting_upgrade"), Some(Oven { kind: "minecraft:blasting", speed: 2, fuel: 100 }));
        assert_eq!(oven("smelting_upgrade").unwrap().per_coal(), 8);
        assert_eq!(oven("magnet_upgrade"), None);
    }

    #[test]
    fn each_furnace_is_faster_and_burns_less() {
        let mut last = oven("smelting_upgrade").unwrap();
        for (id, _) in FURNACES {
            let next = oven(id).unwrap();
            assert!(next.speed > last.speed && next.per_coal() > last.per_coal(), "{id}");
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
    fn burns_only_coal_and_charcoal() {
        let others = ["oak_log", "oak_planks", "stick", "bamboo", "blaze_rod", "coal_block", "dried_kelp_block", "lava_bucket"];
        let bag = others.iter().enumerate().map(|(slot, id)| (slot, format!("minecraft:{id}"), 64));
        assert_eq!(plan(0, 200, bag), None);
        assert!(!burns("example:coal"));
        // A long cook takes from both stacks.
        let both = [(3, "minecraft:charcoal".into(), 1), (5, "minecraft:coal".into(), 4)];
        assert_eq!(plan(0, 2000, both.into_iter()).unwrap(), Charge { left: 1200, take: vec![(3, 1), (5, 1)] });
    }

    #[test]
    fn cooks_ores_but_no_tools_without_a_list() {
        assert!(["minecraft:raw_iron", "powah:uraninite_raw", "minecraft:deepslate_gold_ore"].into_iter().all(raw));
        assert!(!["minecraft:iron_pickaxe", "minecraft:cobblestone", "minecraft:oak_log"].into_iter().any(raw));
        assert_eq!(name("minecraft:raw_iron"), "Raw Iron");
        let bag = [("minecraft:coal".into(), 2), ("minecraft:oak_log".into(), 9)];
        assert_eq!(total(bag.into_iter()), 3200);
    }

    #[test]
    fn skip_other_fuel_and_keep_change() {
        let bag = [
            (0, "minecraft:oak_log".into(), 8),
            (2, "minecraft:blaze_rod".into(), 1),
            (1, "minecraft:coal".into(), 3),
        ];
        let paid = plan(0, 200, bag.into_iter()).unwrap();
        assert_eq!(
            paid,
            Charge {
                left: 1400,
                take: vec![(1, 1)]
            }
        );
        assert_eq!(
            plan(paid.left, 200, std::iter::empty()).unwrap().left,
            1200
        );
        assert_eq!(plan(0, 200, std::iter::empty()), None);
    }
}
