//! Plan a whole cook before charging the backpack. Only coal and charcoal burn, so nothing else is lost.
/// Recipe type and speed relative to a furnace.
pub fn recipe(path: &str) -> Option<(&'static str, u32)> {
    match path.strip_prefix("auto_").unwrap_or(path) {
        "smelting_upgrade" => Some(("minecraft:smelting", 1)),
        "smoking_upgrade" => Some(("minecraft:smoking", 2)),
        "blasting_upgrade" => Some(("minecraft:blasting", 2)),
        _ => None,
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
        assert_eq!(recipe("smelting_upgrade"), Some(("minecraft:smelting", 1)));
        assert_eq!(recipe("auto_smoking_upgrade"), Some(("minecraft:smoking", 2)));
        assert_eq!(recipe("blasting_upgrade"), Some(("minecraft:blasting", 2)));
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
