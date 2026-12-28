//! Plan a whole cook before charging the backpack. Short fuels can span stacks.
/// Recipe type and speed relative to a furnace.
pub fn recipe(path: &str) -> Option<(&'static str, u32)> {
    match path.strip_prefix("auto_").unwrap_or(path) {
        "smelting_upgrade" => Some(("minecraft:smelting", 1)),
        "smoking_upgrade" => Some(("minecraft:smoking", 2)),
        "blasting_upgrade" => Some(("minecraft:blasting", 2)),
        _ => None,
    }
}

fn ticks(id: &str) -> u32 {
    let Some(path) = id.strip_prefix("minecraft:") else {
        return 0;
    };
    match path {
        "coal_block" => 16000,
        "dried_kelp_block" => 4000,
        "blaze_rod" => 2400,
        "coal" | "charcoal" => 1600,
        "stick" => 100,
        "bamboo" => 50,
        "crimson_planks" | "warped_planks" => 0,
        p if p.ends_with("_planks") || p.ends_with("_log") || p.ends_with("_wood") => 300,
        _ => 0,
    }
}

/// Fuel that is no building material. An upgrade without a list burns nothing else.
pub fn lasting(id: &str) -> bool {
    ticks(id) >= 1600
}

/// How long all of the fuel burns, in ticks.
pub fn total(stacks: impl Iterator<Item = (String, u32)>) -> u64 {
    stacks.map(|(id, count)| u64::from(ticks(&id)) * u64::from(count)).sum()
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
    input: usize,
    stacks: impl Iterator<Item = (usize, String, u32)>,
) -> Option<Charge> {
    let mut take = Vec::new();
    if burn < cost {
        let mut fuels: Vec<_> = stacks
            .filter_map(|(slot, id, count)| {
                let time = ticks(&id);
                (time > 0).then_some((slot, time, count))
            })
            .collect();
        // Use coal and charcoal before other fuel. Spare the input stack on ties.
        fuels.sort_by_key(|&(slot, time, _)| (time != 1600, time <= 300, slot == input));
        for (slot, time, count) in fuels {
            let used = count.min((cost - burn).div_ceil(time));
            take.push((slot, used));
            burn += used * time;
            if burn >= cost {
                break;
            }
        }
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
    fn costs_and_short_fuels() {
        let cost = 200;
        assert_eq!(recipe("smelting_upgrade"), Some(("minecraft:smelting", 1)));
        assert_eq!(
            recipe("auto_smoking_upgrade"),
            Some(("minecraft:smoking", 2))
        );
        assert_eq!(recipe("blasting_upgrade"), Some(("minecraft:blasting", 2)));
        let bamboo = |n| (1, "minecraft:bamboo".into(), n);
        assert_eq!(plan(0, cost, 0, [bamboo(3)].into_iter()), None);
        assert_eq!(
            plan(0, cost, 0, [bamboo(5)].into_iter()).unwrap().take,
            [(1, 4)]
        );
        let mixed = [bamboo(2), (2, "minecraft:stick".into(), 1)];
        assert_eq!(
            plan(0, cost, 0, mixed.into_iter()).unwrap(),
            Charge {
                left: 0,
                take: vec![(1, 2), (2, 1)]
            }
        );
    }

    #[test]
    fn cooks_ores_but_no_tools_without_a_list() {
        assert!(["minecraft:raw_iron", "powah:uraninite_raw", "minecraft:deepslate_gold_ore"].into_iter().all(raw));
        assert!(!["minecraft:iron_pickaxe", "minecraft:cobblestone", "minecraft:oak_log"].into_iter().any(raw));
        assert_eq!(name("minecraft:raw_iron"), "Raw Iron");
        let bag = [("minecraft:coal".into(), 2), ("minecraft:dirt".into(), 9)];
        assert_eq!(total(bag.into_iter()), 3200);
        assert!(["minecraft:coal", "minecraft:charcoal", "minecraft:blaze_rod"].into_iter().all(lasting));
        assert!(!["minecraft:oak_log", "minecraft:oak_planks", "minecraft:stick"].into_iter().any(lasting));
    }

    #[test]
    fn prefer_coal_and_keep_change() {
        let bag = [
            (0, "minecraft:oak_log".into(), 8),
            (2, "minecraft:blaze_rod".into(), 1),
            (1, "minecraft:coal".into(), 3),
        ];
        let paid = plan(0, 200, 0, bag.into_iter()).unwrap();
        assert_eq!(
            paid,
            Charge {
                left: 1400,
                take: vec![(1, 1)]
            }
        );
        assert_eq!(
            plan(paid.left, 200, 0, std::iter::empty()).unwrap().left,
            1200
        );
        assert_eq!(plan(0, 200, 0, std::iter::empty()), None);
        assert_eq!(ticks("example:coal"), 0);
    }
}
