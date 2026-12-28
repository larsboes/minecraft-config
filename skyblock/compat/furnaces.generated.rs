// Written by skyblock/generate.ts from gear.ts.
/// The furnace upgrades of Sky Trees.
const FURNACES: [(&str, Oven); 4] = [
    ("iron_furnace_upgrade", Oven { kind: "minecraft:smelting", speed: 2, fuel: 80 }),
    ("gold_furnace_upgrade", Oven { kind: "minecraft:smelting", speed: 4, fuel: 60 }),
    ("diamond_furnace_upgrade", Oven { kind: "minecraft:smelting", speed: 8, fuel: 40 }),
    ("netherite_furnace_upgrade", Oven { kind: "minecraft:smelting", speed: 16, fuel: 20 }),
];
/// Every item in their recipes. The recipe code knows only items that were named to it at the start.
pub const FURNACE_ITEMS: [&str; 12] = [
    "sky_trees:iron_furnace_upgrade",
    "sophisticatedbackpacks:smelting_upgrade",
    "sophisticatedbackpacks:auto_smelting_upgrade",
    "minecraft:iron_ingot",
    "minecraft:redstone",
    "sky_trees:gold_furnace_upgrade",
    "minecraft:gold_ingot",
    "sky_trees:diamond_furnace_upgrade",
    "minecraft:diamond",
    "minecraft:redstone_block",
    "sky_trees:netherite_furnace_upgrade",
    "minecraft:netherite_ingot",
];
