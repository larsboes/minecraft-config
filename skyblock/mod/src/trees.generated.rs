// Written by skyblock/generate.ts from trees.ts.
/// Each tree's sapling block and the feature it grows into.
const TREES: [(&str, &str); 19] = [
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
];
/// Each pot, what it grows, and the chance out of 10000 that a random tick adds one.
const POTS: [(&str, &str, i32); 19] = [
    ("sky_trees:dirt_pot", "minecraft:dirt", 10000),
    ("sky_trees:stone_pot", "minecraft:cobblestone", 10000),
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
];
const POT_MAX: u32 = 7;
/// What the sieve takes, and the loot table it rolls.
const SIEVE: [(&str, &str); 4] = [
    ("minecraft:dirt", "skyblock:sieve/dirt"),
    ("minecraft:gravel", "skyblock:sieve/gravel"),
    ("minecraft:sand", "skyblock:sieve/sand"),
    ("sky_trees:dust", "skyblock:sieve/dust"),
];
