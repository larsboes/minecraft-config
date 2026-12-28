// Written by skyblock/generate.ts from trees.ts.
/// Each tree's sapling block, the feature it grows into, and how many crouches it takes on average to act on it.
const TREES: [(&str, &str, i32); 55] = [
    ("sky_trees:dirt_sapling", "sky_trees:dirt", 2),
    ("sky_trees:stone_sapling", "sky_trees:stone", 2),
    ("sky_trees:sand_sapling", "sky_trees:sand", 2),
    ("sky_trees:clay_sapling", "sky_trees:clay", 2),
    ("sky_trees:coal_sapling", "sky_trees:coal", 3),
    ("sky_trees:iron_sapling", "sky_trees:iron", 3),
    ("sky_trees:copper_sapling", "sky_trees:copper", 3),
    ("sky_trees:redstone_sapling", "sky_trees:redstone", 4),
    ("sky_trees:osmium_sapling", "sky_trees:osmium", 4),
    ("sky_trees:tin_sapling", "sky_trees:tin", 4),
    ("sky_trees:gold_sapling", "sky_trees:gold", 5),
    ("sky_trees:lead_sapling", "sky_trees:lead", 5),
    ("sky_trees:lapis_sapling", "sky_trees:lapis", 4),
    ("sky_trees:quartz_sapling", "sky_trees:quartz", 4),
    ("sky_trees:certus_sapling", "sky_trees:certus", 4),
    ("sky_trees:sky_stone_sapling", "sky_trees:sky_stone", 4),
    ("sky_trees:diamond_sapling", "sky_trees:diamond", 7),
    ("sky_trees:fluorite_sapling", "sky_trees:fluorite", 5),
    ("sky_trees:uranium_sapling", "sky_trees:uranium", 5),
    ("sky_trees:leather_sapling", "sky_trees:leather", 4),
    ("sky_trees:bone_sapling", "sky_trees:bone", 3),
    ("sky_trees:slime_sapling", "sky_trees:slime", 4),
    ("sky_trees:gunpowder_sapling", "sky_trees:gunpowder", 4),
    ("sky_trees:obsidian_sapling", "sky_trees:obsidian", 5),
    ("sky_trees:ender_sapling", "sky_trees:ender", 7),
    ("sky_trees:blaze_sapling", "sky_trees:blaze", 7),
    ("sky_trees:string_sapling", "sky_trees:string", 3),
    ("sky_trees:feather_sapling", "sky_trees:feather", 3),
    ("sky_trees:glowstone_sapling", "sky_trees:glowstone", 4),
    ("sky_trees:amethyst_sapling", "sky_trees:amethyst", 4),
    ("sky_trees:prismarine_sapling", "sky_trees:prismarine", 4),
    ("sky_trees:emerald_sapling", "sky_trees:emerald", 7),
    ("sky_trees:netherite_sapling", "sky_trees:netherite", 10),
    ("sky_trees:experience_sapling", "sky_trees:experience", 7),
    ("sky_trees:wool_sapling", "sky_trees:wool", 3),
    ("sky_trees:ink_sapling", "sky_trees:ink", 3),
    ("sky_trees:ice_sapling", "sky_trees:ice", 3),
    ("sky_trees:honey_sapling", "sky_trees:honey", 4),
    ("sky_trees:bio_fuel_sapling", "sky_trees:bio_fuel", 3),
    ("sky_trees:sulfur_sapling", "sky_trees:sulfur", 4),
    ("sky_trees:silicon_sapling", "sky_trees:silicon", 4),
    ("sky_trees:fluix_sapling", "sky_trees:fluix", 5),
    ("sky_trees:uraninite_sapling", "sky_trees:uraninite", 5),
    ("sky_trees:phantom_sapling", "sky_trees:phantom", 5),
    ("sky_trees:echo_sapling", "sky_trees:echo", 7),
    ("sky_trees:sponge_sapling", "sky_trees:sponge", 7),
    ("sky_trees:soul_sapling", "sky_trees:soul", 3),
    ("sky_trees:magma_sapling", "sky_trees:magma", 5),
    ("sky_trees:ghast_sapling", "sky_trees:ghast", 7),
    ("sky_trees:skull_sapling", "sky_trees:skull", 10),
    ("sky_trees:breeze_sapling", "sky_trees:breeze", 7),
    ("sky_trees:end_stone_sapling", "sky_trees:end_stone", 2),
    ("sky_trees:chorus_sapling", "sky_trees:chorus", 4),
    ("sky_trees:shulker_sapling", "sky_trees:shulker", 7),
    ("sky_trees:star_sapling", "sky_trees:star", 10),
];
/// How many different items a pot grows.
const POT_SLOTS: usize = 5;
/// Each tree, its pot block of older worlds, and what a pot grows with how many a random tick adds on average, times 10000.
const POTS: [(&str, &str, [(&str, i32); POT_SLOTS]); 55] = [
    ("dirt", "sky_trees:dirt_pot", [("minecraft:dirt", 84000), ("sky_trees:dirt_sapling", 12000), ("minecraft:oak_log", 19636), ("minecraft:stick", 4800), ("sky_trees:dirt_leaves", 24000)]),
    ("stone", "sky_trees:stone_pot", [("minecraft:cobblestone", 84000), ("sky_trees:stone_sapling", 12000), ("minecraft:oak_log", 19636), ("minecraft:stick", 4800), ("sky_trees:stone_leaves", 24000)]),
    ("sand", "sky_trees:sand_pot", [("minecraft:sand", 84000), ("sky_trees:sand_sapling", 12000), ("minecraft:oak_log", 19636), ("minecraft:stick", 4800), ("sky_trees:sand_leaves", 24000)]),
    ("clay", "sky_trees:clay_pot", [("minecraft:clay_ball", 84000), ("sky_trees:clay_sapling", 12000), ("minecraft:oak_log", 19636), ("minecraft:stick", 4800), ("sky_trees:clay_leaves", 24000)]),
    ("coal", "sky_trees:coal_pot", [("minecraft:coal", 48000), ("sky_trees:coal_sapling", 12000), ("minecraft:oak_log", 19636), ("minecraft:stick", 4800), ("sky_trees:coal_leaves", 24000)]),
    ("iron", "sky_trees:iron_pot", [("minecraft:raw_iron", 48000), ("sky_trees:iron_sapling", 12000), ("minecraft:oak_log", 19636), ("minecraft:stick", 4800), ("sky_trees:iron_leaves", 24000)]),
    ("copper", "sky_trees:copper_pot", [("minecraft:raw_copper", 48000), ("sky_trees:copper_sapling", 12000), ("minecraft:oak_log", 19636), ("minecraft:stick", 4800), ("sky_trees:copper_leaves", 24000)]),
    ("redstone", "sky_trees:redstone_pot", [("minecraft:redstone", 42000), ("sky_trees:redstone_sapling", 10000), ("minecraft:oak_log", 16364), ("minecraft:stick", 4000), ("sky_trees:redstone_leaves", 20000)]),
    ("osmium", "sky_trees:osmium_pot", [("mekanism:raw_osmium", 28000), ("sky_trees:osmium_sapling", 10000), ("minecraft:oak_log", 16364), ("minecraft:stick", 4000), ("sky_trees:osmium_leaves", 20000)]),
    ("tin", "sky_trees:tin_pot", [("mekanism:raw_tin", 28000), ("sky_trees:tin_sapling", 10000), ("minecraft:oak_log", 16364), ("minecraft:stick", 4000), ("sky_trees:tin_leaves", 20000)]),
    ("gold", "sky_trees:gold_pot", [("minecraft:raw_gold", 14400), ("sky_trees:gold_sapling", 8000), ("minecraft:oak_log", 13091), ("minecraft:stick", 3200), ("sky_trees:gold_leaves", 16000)]),
    ("lead", "sky_trees:lead_pot", [("mekanism:raw_lead", 17280), ("sky_trees:lead_sapling", 8000), ("minecraft:oak_log", 13091), ("minecraft:stick", 3200), ("sky_trees:lead_leaves", 16000)]),
    ("lapis", "sky_trees:lapis_pot", [("minecraft:lapis_lazuli", 42000), ("sky_trees:lapis_sapling", 10000), ("minecraft:oak_log", 16364), ("minecraft:stick", 4000), ("sky_trees:lapis_leaves", 20000)]),
    ("quartz", "sky_trees:quartz_pot", [("minecraft:quartz", 36400), ("sky_trees:quartz_sapling", 10000), ("minecraft:oak_log", 16364), ("minecraft:stick", 4000), ("sky_trees:quartz_leaves", 20000)]),
    ("certus", "sky_trees:certus_pot", [("ae2:certus_quartz_crystal", 28000), ("sky_trees:certus_sapling", 10000), ("minecraft:oak_log", 16364), ("minecraft:stick", 4000), ("sky_trees:certus_leaves", 20000)]),
    ("sky_stone", "sky_trees:sky_stone_pot", [("ae2:sky_stone_block", 28000), ("sky_trees:sky_stone_sapling", 10000), ("minecraft:oak_log", 16364), ("minecraft:stick", 4000), ("sky_trees:sky_stone_leaves", 20000)]),
    ("diamond", "sky_trees:diamond_pot", [("minecraft:diamond", 4320), ("sky_trees:diamond_sapling", 6000), ("minecraft:oak_log", 9818), ("minecraft:stick", 2400), ("sky_trees:diamond_leaves", 12000)]),
    ("fluorite", "sky_trees:fluorite_pot", [("mekanism:fluorite_gem", 14400), ("sky_trees:fluorite_sapling", 8000), ("minecraft:oak_log", 13091), ("minecraft:stick", 3200), ("sky_trees:fluorite_leaves", 16000)]),
    ("uranium", "sky_trees:uranium_pot", [("mekanism:raw_uranium", 14400), ("sky_trees:uranium_sapling", 8000), ("minecraft:oak_log", 13091), ("minecraft:stick", 3200), ("sky_trees:uranium_leaves", 16000)]),
    ("leather", "sky_trees:leather_pot", [("minecraft:leather", 28000), ("sky_trees:leather_sapling", 10000), ("minecraft:oak_log", 16364), ("minecraft:stick", 4000), ("sky_trees:leather_leaves", 20000)]),
    ("bone", "sky_trees:bone_pot", [("minecraft:bone", 48000), ("sky_trees:bone_sapling", 12000), ("minecraft:oak_log", 19636), ("minecraft:stick", 4800), ("sky_trees:bone_leaves", 24000)]),
    ("slime", "sky_trees:slime_pot", [("minecraft:slime_ball", 28000), ("sky_trees:slime_sapling", 10000), ("minecraft:oak_log", 16364), ("minecraft:stick", 4000), ("sky_trees:slime_leaves", 20000)]),
    ("gunpowder", "sky_trees:gunpowder_pot", [("minecraft:gunpowder", 28000), ("sky_trees:gunpowder_sapling", 10000), ("minecraft:oak_log", 16364), ("minecraft:stick", 4000), ("sky_trees:gunpowder_leaves", 20000)]),
    ("obsidian", "sky_trees:obsidian_pot", [("minecraft:obsidian", 18720), ("sky_trees:obsidian_sapling", 8000), ("minecraft:oak_log", 13091), ("minecraft:stick", 3200), ("sky_trees:obsidian_leaves", 16000)]),
    ("ender", "sky_trees:ender_pot", [("minecraft:ender_pearl", 5400), ("sky_trees:ender_sapling", 6000), ("minecraft:oak_log", 9818), ("minecraft:stick", 2400), ("sky_trees:ender_leaves", 12000)]),
    ("blaze", "sky_trees:blaze_pot", [("minecraft:blaze_rod", 5400), ("sky_trees:blaze_sapling", 6000), ("minecraft:oak_log", 9818), ("minecraft:stick", 2400), ("sky_trees:blaze_leaves", 12000)]),
    ("string", "sky_trees:string_pot", [("minecraft:string", 48000), ("sky_trees:string_sapling", 12000), ("minecraft:oak_log", 19636), ("minecraft:stick", 4800), ("sky_trees:string_leaves", 24000)]),
    ("feather", "sky_trees:feather_pot", [("minecraft:feather", 48000), ("sky_trees:feather_sapling", 12000), ("minecraft:oak_log", 19636), ("minecraft:stick", 4800), ("sky_trees:feather_leaves", 24000)]),
    ("glowstone", "sky_trees:glowstone_pot", [("minecraft:glowstone_dust", 42000), ("sky_trees:glowstone_sapling", 10000), ("minecraft:oak_log", 16364), ("minecraft:stick", 4000), ("sky_trees:glowstone_leaves", 20000)]),
    ("amethyst", "sky_trees:amethyst_pot", [("minecraft:amethyst_shard", 28000), ("sky_trees:amethyst_sapling", 10000), ("minecraft:oak_log", 16364), ("minecraft:stick", 4000), ("sky_trees:amethyst_leaves", 20000)]),
    ("prismarine", "sky_trees:prismarine_pot", [("minecraft:prismarine_shard", 33600), ("sky_trees:prismarine_sapling", 10000), ("minecraft:oak_log", 16364), ("minecraft:stick", 4000), ("sky_trees:prismarine_leaves", 20000)]),
    ("emerald", "sky_trees:emerald_pot", [("minecraft:emerald", 5400), ("sky_trees:emerald_sapling", 6000), ("minecraft:oak_log", 9818), ("minecraft:stick", 2400), ("sky_trees:emerald_leaves", 12000)]),
    ("netherite", "sky_trees:netherite_pot", [("minecraft:netherite_scrap", 720), ("sky_trees:netherite_sapling", 3000), ("minecraft:oak_log", 4909), ("minecraft:stick", 1200), ("sky_trees:netherite_leaves", 6000)]),
    ("experience", "sky_trees:experience_pot", [("minecraft:experience_bottle", 6480), ("sky_trees:experience_sapling", 6000), ("minecraft:oak_log", 9818), ("minecraft:stick", 2400), ("sky_trees:experience_leaves", 12000)]),
    ("wool", "sky_trees:wool_pot", [("minecraft:white_wool", 48000), ("sky_trees:wool_sapling", 12000), ("minecraft:oak_log", 19636), ("minecraft:stick", 4800), ("sky_trees:wool_leaves", 24000)]),
    ("ink", "sky_trees:ink_pot", [("minecraft:ink_sac", 48000), ("sky_trees:ink_sapling", 12000), ("minecraft:oak_log", 19636), ("minecraft:stick", 4800), ("sky_trees:ink_leaves", 24000)]),
    ("ice", "sky_trees:ice_pot", [("minecraft:ice", 48000), ("sky_trees:ice_sapling", 12000), ("minecraft:oak_log", 19636), ("minecraft:stick", 4800), ("sky_trees:ice_leaves", 24000)]),
    ("honey", "sky_trees:honey_pot", [("minecraft:honeycomb", 28000), ("sky_trees:honey_sapling", 10000), ("minecraft:oak_log", 16364), ("minecraft:stick", 4000), ("sky_trees:honey_leaves", 20000)]),
    ("bio_fuel", "sky_trees:bio_fuel_pot", [("mekanism:bio_fuel", 48000), ("sky_trees:bio_fuel_sapling", 12000), ("minecraft:oak_log", 19636), ("minecraft:stick", 4800), ("sky_trees:bio_fuel_leaves", 24000)]),
    ("sulfur", "sky_trees:sulfur_pot", [("mekanism:dust_sulfur", 28000), ("sky_trees:sulfur_sapling", 10000), ("minecraft:oak_log", 16364), ("minecraft:stick", 4000), ("sky_trees:sulfur_leaves", 20000)]),
    ("silicon", "sky_trees:silicon_pot", [("ae2:silicon", 28000), ("sky_trees:silicon_sapling", 10000), ("minecraft:oak_log", 16364), ("minecraft:stick", 4000), ("sky_trees:silicon_leaves", 20000)]),
    ("fluix", "sky_trees:fluix_pot", [("ae2:fluix_crystal", 14400), ("sky_trees:fluix_sapling", 8000), ("minecraft:oak_log", 13091), ("minecraft:stick", 3200), ("sky_trees:fluix_leaves", 16000)]),
    ("uraninite", "sky_trees:uraninite_pot", [("powah:uraninite_raw", 14400), ("sky_trees:uraninite_sapling", 8000), ("minecraft:oak_log", 13091), ("minecraft:stick", 3200), ("sky_trees:uraninite_leaves", 16000)]),
    ("phantom", "sky_trees:phantom_pot", [("minecraft:phantom_membrane", 14400), ("sky_trees:phantom_sapling", 8000), ("minecraft:oak_log", 13091), ("minecraft:stick", 3200), ("sky_trees:phantom_leaves", 16000)]),
    ("echo", "sky_trees:echo_pot", [("minecraft:echo_shard", 5400), ("sky_trees:echo_sapling", 6000), ("minecraft:oak_log", 9818), ("minecraft:stick", 2400), ("sky_trees:echo_leaves", 12000)]),
    ("sponge", "sky_trees:sponge_pot", [("minecraft:sponge", 5400), ("sky_trees:sponge_sapling", 6000), ("minecraft:oak_log", 9818), ("minecraft:stick", 2400), ("sky_trees:sponge_leaves", 12000)]),
    ("soul", "sky_trees:soul_pot", [("minecraft:soul_sand", 48000), ("sky_trees:soul_sapling", 12000), ("minecraft:oak_log", 19636), ("minecraft:stick", 4800), ("sky_trees:soul_leaves", 24000)]),
    ("magma", "sky_trees:magma_pot", [("minecraft:magma_cream", 14400), ("sky_trees:magma_sapling", 8000), ("minecraft:oak_log", 13091), ("minecraft:stick", 3200), ("sky_trees:magma_leaves", 16000)]),
    ("ghast", "sky_trees:ghast_pot", [("minecraft:ghast_tear", 5400), ("sky_trees:ghast_sapling", 6000), ("minecraft:oak_log", 9818), ("minecraft:stick", 2400), ("sky_trees:ghast_leaves", 12000)]),
    ("skull", "sky_trees:skull_pot", [("minecraft:wither_skeleton_skull", 720), ("sky_trees:skull_sapling", 3000), ("minecraft:oak_log", 4909), ("minecraft:stick", 1200), ("sky_trees:skull_leaves", 6000)]),
    ("breeze", "sky_trees:breeze_pot", [("minecraft:breeze_rod", 5400), ("sky_trees:breeze_sapling", 6000), ("minecraft:oak_log", 9818), ("minecraft:stick", 2400), ("sky_trees:breeze_leaves", 12000)]),
    ("end_stone", "sky_trees:end_stone_pot", [("minecraft:end_stone", 84000), ("sky_trees:end_stone_sapling", 12000), ("minecraft:oak_log", 19636), ("minecraft:stick", 4800), ("sky_trees:end_stone_leaves", 24000)]),
    ("chorus", "sky_trees:chorus_pot", [("minecraft:chorus_fruit", 28000), ("sky_trees:chorus_sapling", 10000), ("minecraft:oak_log", 16364), ("minecraft:stick", 4000), ("sky_trees:chorus_leaves", 20000)]),
    ("shulker", "sky_trees:shulker_pot", [("minecraft:shulker_shell", 5400), ("sky_trees:shulker_sapling", 6000), ("minecraft:oak_log", 9818), ("minecraft:stick", 2400), ("sky_trees:shulker_leaves", 12000)]),
    ("star", "sky_trees:star_pot", [("minecraft:nether_star", 576), ("sky_trees:star_sapling", 3000), ("minecraft:oak_log", 4909), ("minecraft:stick", 1200), ("sky_trees:star_leaves", 6000)]),
];
const POT_MAX: u32 = 64;
/// The Tree Pot's slots for soil, sapling and hopper come first, then those for what grew.
const POT_IN: usize = 3;
const POT_OUT: usize = 15;
/// What a pot can become: the name, the item it costs, its name, and how many. Each one holds one more tree.
const POT_RANKS: [(&str, &str, &str, u32); 3] = [("Iron Pot", "minecraft:iron_ingot", "Iron Ingot", 8), ("Gold Pot", "minecraft:gold_ingot", "Gold Ingot", 8), ("Diamond Pot", "minecraft:diamond", "Diamond", 4)];
/// What feeds a pot, and for how many harvests.
const POT_FOOD: [(&str, i32); 2] = [("sky_trees:compost", 16), ("minecraft:bone_meal", 8)];
const POT_LEVELS: i32 = 10;
const POT_POINTS: i32 = 5;
/// In tenths of the speed in dirt.
const LEVEL_BONUS: i32 = 2;
const FOOD_BONUS: i32 = 20;
/// What the Crucible melts, how many make a bucket of lava, and how many buckets it holds.
const MELTS: [&str; 4] = ["minecraft:cobblestone", "minecraft:stone", "minecraft:cobbled_deepslate", "minecraft:netherrack"];
const STONES: u32 = 4;
const CRUCIBLE_BUCKETS: u32 = 4;
/// What heats it from below, and how many stones that melts at a random tick.
const HEAT: [(&str, u32); 8] = [("minecraft:torch", 1), ("minecraft:soul_torch", 1), ("minecraft:campfire", 2), ("minecraft:soul_campfire", 2), ("minecraft:fire", 3), ("minecraft:soul_fire", 3), ("minecraft:magma_block", 3), ("minecraft:lava", 4)];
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
/// Random ticks of one block in an hour, times 100.
const HOUR: i32 = 5273;
/// The island blocks and the function each one runs.
const ISLANDS: [(&str, &str); 6] = [
    ("sky_trees:meadow_island", "skyblock:islands/meadow"),
    ("sky_trees:cherry_island", "skyblock:islands/cherry"),
    ("sky_trees:desert_island", "skyblock:islands/desert"),
    ("sky_trees:jungle_island", "skyblock:islands/jungle"),
    ("sky_trees:swamp_island", "skyblock:islands/swamp"),
    ("sky_trees:mushroom_island", "skyblock:islands/mushroom"),
];
