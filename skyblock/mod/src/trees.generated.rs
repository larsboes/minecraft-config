// Written by skyblock/generate.ts from trees.ts.
/// Each tree's sapling block and the feature it grows into.
const TREES: [(&str, &str); 34] = [
    ("sky_trees:dirt_sapling", "sky_trees:dirt"),
    ("sky_trees:stone_sapling", "sky_trees:stone"),
    ("sky_trees:sand_sapling", "sky_trees:sand"),
    ("sky_trees:clay_sapling", "sky_trees:clay"),
    ("sky_trees:coal_sapling", "sky_trees:coal"),
    ("sky_trees:iron_sapling", "sky_trees:iron"),
    ("sky_trees:copper_sapling", "sky_trees:copper"),
    ("sky_trees:redstone_sapling", "sky_trees:redstone"),
    ("sky_trees:osmium_sapling", "sky_trees:osmium"),
    ("sky_trees:tin_sapling", "sky_trees:tin"),
    ("sky_trees:gold_sapling", "sky_trees:gold"),
    ("sky_trees:lead_sapling", "sky_trees:lead"),
    ("sky_trees:lapis_sapling", "sky_trees:lapis"),
    ("sky_trees:quartz_sapling", "sky_trees:quartz"),
    ("sky_trees:certus_sapling", "sky_trees:certus"),
    ("sky_trees:sky_stone_sapling", "sky_trees:sky_stone"),
    ("sky_trees:diamond_sapling", "sky_trees:diamond"),
    ("sky_trees:fluorite_sapling", "sky_trees:fluorite"),
    ("sky_trees:uranium_sapling", "sky_trees:uranium"),
    ("sky_trees:leather_sapling", "sky_trees:leather"),
    ("sky_trees:bone_sapling", "sky_trees:bone"),
    ("sky_trees:slime_sapling", "sky_trees:slime"),
    ("sky_trees:gunpowder_sapling", "sky_trees:gunpowder"),
    ("sky_trees:obsidian_sapling", "sky_trees:obsidian"),
    ("sky_trees:ender_sapling", "sky_trees:ender"),
    ("sky_trees:blaze_sapling", "sky_trees:blaze"),
    ("sky_trees:string_sapling", "sky_trees:string"),
    ("sky_trees:feather_sapling", "sky_trees:feather"),
    ("sky_trees:glowstone_sapling", "sky_trees:glowstone"),
    ("sky_trees:amethyst_sapling", "sky_trees:amethyst"),
    ("sky_trees:prismarine_sapling", "sky_trees:prismarine"),
    ("sky_trees:emerald_sapling", "sky_trees:emerald"),
    ("sky_trees:netherite_sapling", "sky_trees:netherite"),
    ("sky_trees:experience_sapling", "sky_trees:experience"),
];
/// Each pot, what it grows, and the chance out of 10000 that a random tick adds one.
const POTS: [(&str, &str, i32); 34] = [
    ("sky_trees:dirt_pot", "minecraft:dirt", 10500),
    ("sky_trees:stone_pot", "minecraft:cobblestone", 10500),
    ("sky_trees:sand_pot", "minecraft:sand", 9000),
    ("sky_trees:clay_pot", "minecraft:clay_ball", 9000),
    ("sky_trees:coal_pot", "minecraft:coal", 6000),
    ("sky_trees:iron_pot", "minecraft:raw_iron", 4500),
    ("sky_trees:copper_pot", "minecraft:raw_copper", 6000),
    ("sky_trees:redstone_pot", "minecraft:redstone", 7500),
    ("sky_trees:osmium_pot", "mekanism:raw_osmium", 3600),
    ("sky_trees:tin_pot", "mekanism:raw_tin", 3600),
    ("sky_trees:gold_pot", "minecraft:raw_gold", 3000),
    ("sky_trees:lead_pot", "mekanism:raw_lead", 3000),
    ("sky_trees:lapis_pot", "minecraft:lapis_lazuli", 6000),
    ("sky_trees:quartz_pot", "minecraft:quartz", 4500),
    ("sky_trees:certus_pot", "ae2:certus_quartz_crystal", 3600),
    ("sky_trees:sky_stone_pot", "ae2:sky_stone_block", 3600),
    ("sky_trees:diamond_pot", "minecraft:diamond", 900),
    ("sky_trees:fluorite_pot", "mekanism:fluorite_gem", 2400),
    ("sky_trees:uranium_pot", "mekanism:raw_uranium", 1800),
    ("sky_trees:leather_pot", "minecraft:leather", 3600),
    ("sky_trees:bone_pot", "minecraft:bone", 4500),
    ("sky_trees:slime_pot", "minecraft:slime_ball", 3600),
    ("sky_trees:gunpowder_pot", "minecraft:gunpowder", 3600),
    ("sky_trees:obsidian_pot", "minecraft:obsidian", 3000),
    ("sky_trees:ender_pot", "minecraft:ender_pearl", 1500),
    ("sky_trees:blaze_pot", "minecraft:blaze_rod", 1500),
    ("sky_trees:string_pot", "minecraft:string", 6000),
    ("sky_trees:feather_pot", "minecraft:feather", 4500),
    ("sky_trees:glowstone_pot", "minecraft:glowstone_dust", 6000),
    ("sky_trees:amethyst_pot", "minecraft:amethyst_shard", 4500),
    ("sky_trees:prismarine_pot", "minecraft:prismarine_shard", 4500),
    ("sky_trees:emerald_pot", "minecraft:emerald", 1500),
    ("sky_trees:netherite_pot", "minecraft:netherite_scrap", 300),
    ("sky_trees:experience_pot", "minecraft:experience_bottle", 1500),
];
const POT_MAX: u32 = 7;
/// What the sieve takes, and the loot table it rolls.
const SIEVE: [(&str, &str); 4] = [
    ("minecraft:dirt", "skyblock:sieve/dirt"),
    ("minecraft:gravel", "skyblock:sieve/gravel"),
    ("minecraft:sand", "skyblock:sieve/sand"),
    ("sky_trees:dust", "skyblock:sieve/dust"),
];
/// What the auto hammer takes, and the loot table it rolls.
const HAMMER: [(&str, &str); 3] = [
    ("minecraft:cobblestone", "skyblock:hammer/cobblestone"),
    ("minecraft:gravel", "skyblock:hammer/gravel"),
    ("minecraft:sand", "skyblock:hammer/sand"),
];
/// The soils in the order of the pot's `soil` state, from 1, and how much faster each one grows.
const SOILS: [(&str, i32); 2] = [
    ("sky_trees:rich_soil", 2),
    ("sky_trees:living_soil", 4),
];
/// The island blocks and the function each one runs.
const ISLANDS: [(&str, &str); 6] = [
    ("sky_trees:meadow_island", "skyblock:islands/meadow"),
    ("sky_trees:cherry_island", "skyblock:islands/cherry"),
    ("sky_trees:desert_island", "skyblock:islands/desert"),
    ("sky_trees:jungle_island", "skyblock:islands/jungle"),
    ("sky_trees:swamp_island", "skyblock:islands/swamp"),
    ("sky_trees:mushroom_island", "skyblock:islands/mushroom"),
];
