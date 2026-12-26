/** Automation, pot soils, islands and the final goal. Like trees.ts, this only holds data. */
type Recipe = { pattern: string[]; key: Record<string, string> };

/** Blocks that process whatever a hopper puts in, and hand the result to the container below. */
export const MACHINES: ({ id: "auto_hammer" | "auto_sieve"; name: string; side: string; top: string } & Recipe)[] = [
  {
    id: "auto_hammer",
    name: "Auto Hammer",
    side: "minecraft:block/blast_furnace_side",
    top: "minecraft:block/gravel",
    pattern: ["IHI", "RTR", "IPI"],
    key: { I: "minecraft:iron_ingot", H: "minecraft:hopper", R: "minecraft:redstone", T: "sky_trees:iron_hammer", P: "minecraft:piston" },
  },
  {
    id: "auto_sieve",
    name: "Auto Sieve",
    side: "minecraft:block/barrel_side",
    top: "sky_trees:block/dust",
    pattern: ["IHI", "RVR", "IPI"],
    key: { I: "minecraft:iron_ingot", H: "minecraft:hopper", R: "minecraft:redstone", V: "sky_trees:sieve", P: "minecraft:piston" },
  },
];

/** Used on a pot. `speed` multiplies its growth. Order is the pot's `soil` state, from 1. */
export const SOILS: ({ id: string; name: string; speed: number; pot: string; color: string; count: number } & Recipe)[] = [
  {
    id: "rich_soil",
    name: "Rich Pot Soil",
    speed: 2,
    pot: "minecraft:block/yellow_terracotta",
    color: "6b4a24",
    count: 1,
    pattern: ["BDB", "DSD", "BDB"],
    key: { B: "minecraft:bone_block", D: "minecraft:dirt", S: "minecraft:slime_ball" },
  },
  {
    id: "living_soil",
    name: "Living Pot Soil",
    speed: 4,
    pot: "minecraft:block/purple_terracotta",
    color: "7a3fa0",
    count: 2,
    pattern: ["RPR", "GDG", "RBR"],
    key: { R: "sky_trees:rich_soil", P: "minecraft:ender_pearl", G: "minecraft:glowstone", D: "minecraft:diamond", B: "minecraft:blaze_rod" },
  },
];

/** Keeps monsters away. Its reach is `TORCH_REACH` in mod/src/torch.rs. */
export const MEGA_TORCH: Recipe & { id: string; name: string } = {
  id: "mega_torch",
  name: "Mega Torch",
  pattern: ["TTT", "GSG", "LLL"],
  key: { T: "minecraft:torch", G: "minecraft:gold_ingot", S: "minecraft:glowstone", L: "#minecraft:logs" },
};

export interface Island {
  id: string;
  name: string;
  biome: string;
  /** Top layer, then the two layers below it. */
  ground: string;
  base: string;
  /** Block textures of the item. */
  top: string;
  side: string;
  /** The middle of the recipe. */
  center: string;
  feature: string;
  /** Blocks beside the tree, on the ground. */
  plants: string[];
  animals: string[];
}

export const ISLANDS: Island[] = [
  { id: "meadow", name: "Meadow", biome: "minecraft:meadow", ground: "minecraft:grass_block", base: "minecraft:dirt", top: "minecraft:block/hay_block_top", side: "minecraft:block/dirt", center: "minecraft:hay_block", feature: "minecraft:birch", plants: ["minecraft:cornflower", "minecraft:oxeye_daisy"], animals: ["minecraft:cow", "minecraft:cow", "minecraft:sheep", "minecraft:sheep", "minecraft:chicken", "minecraft:chicken"] },
  { id: "cherry", name: "Cherry Grove", biome: "minecraft:cherry_grove", ground: "minecraft:grass_block", base: "minecraft:dirt", top: "minecraft:block/cherry_leaves", side: "minecraft:block/dirt", center: "minecraft:apple", feature: "minecraft:cherry", plants: ["minecraft:pink_petals"], animals: ["minecraft:pig", "minecraft:pig", "minecraft:bee", "minecraft:bee"] },
  { id: "desert", name: "Desert", biome: "minecraft:desert", ground: "minecraft:sand", base: "minecraft:sandstone", top: "minecraft:block/sand", side: "minecraft:block/sandstone", center: "minecraft:cactus", feature: "minecraft:cactus", plants: ["minecraft:dead_bush"], animals: ["minecraft:rabbit", "minecraft:rabbit", "minecraft:camel", "minecraft:camel"] },
  { id: "jungle", name: "Jungle", biome: "minecraft:jungle", ground: "minecraft:grass_block", base: "minecraft:dirt", top: "minecraft:block/melon_top", side: "minecraft:block/dirt", center: "minecraft:melon", feature: "minecraft:jungle_tree", plants: ["minecraft:bamboo", "minecraft:fern"], animals: ["minecraft:parrot", "minecraft:parrot", "minecraft:ocelot", "minecraft:ocelot"] },
  { id: "swamp", name: "Swamp", biome: "minecraft:swamp", ground: "minecraft:grass_block", base: "minecraft:mud", top: "minecraft:block/mud", side: "minecraft:block/mud", center: "minecraft:slime_ball", feature: "minecraft:swamp_oak", plants: ["minecraft:blue_orchid", "minecraft:brown_mushroom"], animals: ["minecraft:frog", "minecraft:frog"] },
  { id: "mushroom", name: "Mushroom", biome: "minecraft:mushroom_fields", ground: "minecraft:mycelium", base: "minecraft:dirt", top: "minecraft:block/mycelium_top", side: "minecraft:block/mycelium_side", center: "minecraft:red_mushroom", feature: "minecraft:huge_red_mushroom", plants: ["minecraft:red_mushroom"], animals: ["minecraft:mooshroom", "minecraft:mooshroom"] },
];

/** Three cores of nine different things each, so the final block needs the whole factory. */
export const CORES: { id: string; name: string; color: string; parts: string[] }[] = [
  {
    id: "earth_core",
    name: "Core of Earth",
    color: "d9a441",
    parts: ["minecraft:coal_block", "minecraft:iron_block", "minecraft:copper_block", "minecraft:gold_block", "minecraft:diamond_block", "minecraft:redstone_block", "minecraft:lapis_block", "minecraft:quartz_block", "minecraft:bricks"],
  },
  {
    id: "machine_core",
    name: "Core of Machines",
    color: "5fb7e8",
    parts: ["mekanism:block_osmium", "mekanism:block_tin", "mekanism:block_lead", "mekanism:block_uranium", "mekanism:ultimate_control_circuit", "mekanism:block_fluorite", "mekanism:block_steel", "ae2:fluix_block", "ae2:64k_crafting_storage"],
  },
  {
    id: "life_core",
    name: "Core of Life",
    color: "79d45a",
    parts: ["minecraft:bone_block", "minecraft:slime_block", "minecraft:leather", "minecraft:tnt", "sky_trees:living_soil", "minecraft:obsidian", "minecraft:ender_eye", "minecraft:blaze_rod", "ae2:sky_stone_block"],
  },
];
export const HEART: Recipe & { id: string; name: string } = {
  id: "heart_of_the_sky",
  name: "Heart of the Sky",
  pattern: [" N ", "EML", " D "],
  key: { N: "minecraft:nether_star", E: "sky_trees:earth_core", M: "sky_trees:machine_core", L: "sky_trees:life_core", D: "minecraft:dragon_breath" },
};
