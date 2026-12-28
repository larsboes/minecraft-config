/** Hand tools, the sieve and the early storage recipes. Like trees.ts, this only holds data. */
import { TIERS, type Tree } from "./trees.ts";

export interface Tool {
  id: string;
  name: string;
  kind: "crook" | "hammer";
  /** The vanilla tool it copies durability and damage from. */
  template: string;
  /** Fills the `#` places of the kind's pattern. */
  material: string;
  speed: number;
  color: string;
}

export const TOOLS: Tool[] = [
  { id: "crook", name: "Crook", kind: "crook", template: "minecraft:stone_hoe", material: "minecraft:stick", speed: 6, color: "9a7444" },
  { id: "iron_crook", name: "Iron Crook", kind: "crook", template: "minecraft:iron_hoe", material: "minecraft:iron_ingot", speed: 12, color: "d8d8d8" },
  { id: "diamond_crook", name: "Diamond Crook", kind: "crook", template: "minecraft:diamond_hoe", material: "minecraft:diamond", speed: 18, color: "4aedd9" },
  { id: "stone_hammer", name: "Stone Hammer", kind: "hammer", template: "minecraft:stone_pickaxe", material: "minecraft:cobblestone", speed: 4, color: "8c8c8c" },
  { id: "iron_hammer", name: "Iron Hammer", kind: "hammer", template: "minecraft:iron_pickaxe", material: "minecraft:iron_ingot", speed: 6, color: "d8d8d8" },
  { id: "diamond_hammer", name: "Diamond Hammer", kind: "hammer", template: "minecraft:diamond_pickaxe", material: "minecraft:diamond", speed: 9, color: "4aedd9" },
];
export const PATTERNS = {
  // Not a straight handle: that is the vanilla hoe.
  crook: ["##", " S", "S "],
  hammer: ["###", "#S#", " S "],
};

/** What a hammer turns a block into. Each block gives exactly one of the next. */
export const CRUSH: [block: string, result: string][] = [
  ["minecraft:cobblestone", "minecraft:gravel"],
  ["minecraft:gravel", "minecraft:sand"],
  ["minecraft:sand", "sky_trees:dust"],
];

/** Extra chance per leaf broken with a crook. String is the only early source for backpacks. */
export const CROOK_SAPLING = 0.1;
export const CROOK_STRING = 0.04;

/** What one block gives in the sieve. Each line is rolled on its own. */
export const SIEVE: Record<string, [item: string, chance: number][]> = {
  "minecraft:dirt": [
    ["minecraft:wheat_seeds", 0.15],
    ["minecraft:carrot", 0.04],
    ["minecraft:potato", 0.04],
    ["minecraft:melon_seeds", 0.03],
    ["minecraft:birch_sapling", 0.03],
    ["minecraft:spruce_sapling", 0.03],
    ["minecraft:red_mushroom", 0.02],
    ["minecraft:beetroot_seeds", 0.04],
    ["minecraft:sweet_berries", 0.03],
    ["farmersdelight:cabbage_seeds", 0.04],
    ["farmersdelight:tomato_seeds", 0.04],
    ["farmersdelight:onion", 0.04],
    ["farmersdelight:rice", 0.04],
  ],
  "minecraft:gravel": [
    ["minecraft:flint", 0.2],
    ["minecraft:coal", 0.1],
    ["minecraft:raw_copper", 0.08],
    ["minecraft:raw_iron", 0.07],
    ["mekanism:raw_tin", 0.05],
    ["mekanism:raw_osmium", 0.04],
    ["mekanism:raw_lead", 0.03],
  ],
  "minecraft:sand": [
    ["minecraft:clay_ball", 0.15],
    ["minecraft:raw_gold", 0.04],
    ["minecraft:quartz", 0.04],
    ["minecraft:cactus", 0.03],
    ["ae2:certus_quartz_crystal", 0.03],
  ],
  "sky_trees:dust": [
    ["minecraft:bone_meal", 0.2],
    ["minecraft:redstone", 0.12],
    ["minecraft:lapis_lazuli", 0.05],
    ["minecraft:glowstone_dust", 0.05],
    ["mekanism:fluorite_gem", 0.02],
    ["minecraft:diamond", 0.01],
    ["mekanism:raw_uranium", 0.01],
  ],
};

/** Chance per leaf by Fortune level, on a tree. A pot uses the first one. */
export const SAPLING_CHANCE = [0.05, 0.0625, 0.0833, 0.1];
export const STICK_CHANCE = [0.02, 0.0222, 0.025, 0.0333];
/** Leaves of one grown tree. Counted in game on 2026-12-26, see docs/skyblock.md. */
export const LEAVES = 55;
/** Logs of one grown tree: the trunk placer makes 4 or 5. */
const LOGS = 4.5;
/** How many leaves a pot gives whole. A tree gives them only to shears, so this one is a choice. */
const LEAF_CHANCE = 0.1;
/** A pot holds up to this many of each item, or one stack if that is less. */
export const POT_MAX = 64;
/** Slots of the Tree Pot: soil, sapling and hopper, then what grew. Four different trees need 14, as they share logs and sticks. More saplings and the fertilizer follow. Older worlds have the first 13, so new slots go to the end. */
export const POT_IN = 3;
export const POT_OUT = 15;
/** What a pot can become on its own screen, in order: how many trees it then holds, and what that costs. */
export const POT_RANKS: { name: string; trees: number; item: string; count: number; band: string }[] = [
  { name: "Iron Pot", trees: 2, item: "minecraft:iron_ingot", count: 8, band: "minecraft:block/iron_block" },
  { name: "Gold Pot", trees: 3, item: "minecraft:gold_ingot", count: 8, band: "minecraft:block/gold_block" },
  { name: "Diamond Pot", trees: 4, item: "minecraft:diamond", count: 4, band: "minecraft:block/diamond_block" },
];
/** Each harvest is a point. Level n needs `POT_POINTS * n * (n + 1)` of them. */
export const POT_LEVELS = 10;
export const POT_POINTS = 5;
/** Speeds in tenths of a pot with dirt. They add to the soil's. Multiplied, the rare trees would stop being rare. */
export const LEVEL_BONUS = 2;
export const FOOD_BONUS = 20;
/** What feeds a pot, and for how many harvests. */
export const COMPOST = { id: "compost", name: "Leaf Compost", color: "4a5a26", pattern: ["LLL", "LSL", "LLL"], key: { L: "#minecraft:leaves", S: "minecraft:stick" } as Record<string, string> };
export const POT_FOOD: [item: string, harvests: number][] = [["sky_trees:compost", 16], ["minecraft:bone_meal", 8]];
export const topSpeed = (soil: number) => soil + (POT_LEVELS * LEVEL_BONUS + FOOD_BONUS) / 10;
export const POT_PATTERN = ["B B", "B B", " B "];
/** What a random tick adds to a pot on average, before the soil's speed: the yield of its tier's `pot` leaves. The drop stays first, where older worlds keep it. */
export const potYields = (tree: Tree): [item: string, count: number][] =>
  ([
    [tree.drop, tree.chance],
    [`sky_trees:${tree.id}_sapling`, SAPLING_CHANCE[0]],
    ["minecraft:oak_log", LOGS / LEAVES],
    ["minecraft:stick", STICK_CHANCE[0]],
    [`sky_trees:${tree.id}_leaves`, LEAF_CHANCE],
  ] as [string, number][]).map(([item, chance]) => [item, chance * TIERS[tree.tier].pot]);
/** Random ticks of one block in an hour: 3 in each section of 4096 blocks, 20 times a second. */
export const TICKS_PER_HOUR = (3600 * 20 * 3) / 4096;
/** Older worlds hold up to this many drops in the pot's `stored` state. Now it only says whether the pot is empty. */
export const POT_OLD_MAX = 7;

export interface Furnace {
  id: string;
  name: string;
  /** How many times as fast as a furnace. */
  speed: number;
  /** Percent of a furnace's fuel. */
  fuel: number;
  color: string;
  pattern: string[];
  /** What the letters of the pattern stand for. `U` is one of `from`. */
  parts: Record<string, string>;
  from: string[];
}
const RING = ["MRM", "RUR", "MRM"];
/** Cooking upgrades for the backpack, each made from the one before. compat/fuel.rs reads speed and fuel. */
export const FURNACES: Furnace[] = [
  {
    id: "iron_furnace_upgrade", name: "Iron Furnace Upgrade", speed: 2, fuel: 80, color: "d8d8d8", pattern: RING,
    parts: { M: "minecraft:iron_ingot", R: "minecraft:redstone" },
    from: ["sophisticatedbackpacks:smelting_upgrade", "sophisticatedbackpacks:auto_smelting_upgrade"],
  },
  {
    id: "gold_furnace_upgrade", name: "Gold Furnace Upgrade", speed: 4, fuel: 60, color: "fcd64a", pattern: RING,
    parts: { M: "minecraft:gold_ingot", R: "minecraft:redstone" },
    from: ["sky_trees:iron_furnace_upgrade"],
  },
  {
    id: "diamond_furnace_upgrade", name: "Diamond Furnace Upgrade", speed: 8, fuel: 40, color: "4aedd9", pattern: RING,
    parts: { M: "minecraft:diamond", R: "minecraft:redstone_block" },
    from: ["sky_trees:gold_furnace_upgrade"],
  },
  {
    id: "netherite_furnace_upgrade", name: "Netherite Furnace Upgrade", speed: 16, fuel: 20, color: "8a7478", pattern: ["RMR", "MUM", "RNR"],
    parts: { M: "minecraft:diamond", R: "minecraft:redstone_block", N: "minecraft:netherite_ingot" },
    from: ["sky_trees:diamond_furnace_upgrade"],
  },
];
/** The Crucible. `STONES` of any one of `MELTS` make a bucket of lava, and it holds `BUCKETS` of them. */
export const CRUCIBLE_PATTERN = ["B B", "B B", "BBB"];
export const MELTS = ["minecraft:cobblestone", "minecraft:stone", "minecraft:cobbled_deepslate", "minecraft:netherrack"];
export const STONES = 4;
export const BUCKETS = 4;
/** What may be below it, and how many stones each melts at a random tick. */
export const HEAT: { name: string; blocks: string[]; stones: number }[] = [
  { name: "Torch", blocks: ["minecraft:torch", "minecraft:soul_torch"], stones: 1 },
  { name: "Campfire", blocks: ["minecraft:campfire", "minecraft:soul_campfire"], stones: 2 },
  { name: "Fire or Magma Block", blocks: ["minecraft:fire", "minecraft:soul_fire", "minecraft:magma_block"], stones: 3 },
  { name: "Lava", blocks: ["minecraft:lava"], stones: 4 },
];
/** Buckets of lava in an hour, on average. */
export const lavaRate = (stones: number) => Math.round((stones * TICKS_PER_HOUR) / STONES);

/** Items that one coal cooks in a furnace. */
const PER_COAL = 8;
export const perCoal = (f: Furnace) => Math.floor((PER_COAL * 100) / f.fuel);

/** Cheaper ways to the storage mods' first blocks. Their own recipes need leather, pearls and diamonds. */
export const STORAGE_RECIPES: { id: string; pattern: string[]; key: Record<string, string>; result: string; count?: number }[] = [
  {
    id: "backpack",
    pattern: ["SPS", "SCS", "PPP"],
    key: { S: "minecraft:string", P: "#minecraft:planks", C: "minecraft:chest" },
    result: "sophisticatedbackpacks:backpack",
  },
  {
    id: "inventory_connector",
    pattern: ["PIP", "RCR", "PIP"],
    key: { P: "#minecraft:planks", I: "minecraft:iron_ingot", R: "minecraft:redstone", C: "minecraft:chest" },
    result: "toms_storage:ts.inventory_connector",
  },
  {
    id: "inventory_cable_connector",
    pattern: ["PIP", "RKR", "PIP"],
    key: { P: "#minecraft:planks", I: "minecraft:iron_ingot", R: "minecraft:redstone", K: "toms_storage:ts.inventory_cable" },
    result: "toms_storage:ts.inventory_cable_connector",
  },
  {
    id: "storage_terminal",
    pattern: ["PIP", "RGR", "PCP"],
    key: { P: "#minecraft:planks", I: "minecraft:iron_ingot", R: "minecraft:redstone", G: "minecraft:glass", C: "minecraft:chest" },
    result: "toms_storage:ts.storage_terminal",
  },
  {
    id: "crafting_terminal",
    pattern: ["IRI", "WTW", "IRI"],
    key: { I: "minecraft:iron_ingot", R: "minecraft:redstone", W: "minecraft:crafting_table", T: "toms_storage:ts.storage_terminal" },
    result: "toms_storage:ts.crafting_terminal",
  },
];

/** Recipes the recipe book should show although their mod never unlocks them. AE2 and Mekanism unlock their own. */
export const UNLOCKS = [
  ...["upgrade_base", "pickup_upgrade", "filter_upgrade", "crafting_upgrade", "void_upgrade", "deposit_upgrade", "restock_upgrade", "refill_upgrade", "compacting_upgrade",
    "feeding_upgrade", "smelting_upgrade", "stack_upgrade_starter_tier", "stack_upgrade_tier_1_from_starter", "stack_upgrade_tier_2"].map((id) => `sophisticatedbackpacks:${id}`),
  ...["oak_barrel", "oak_chest", "oak_chest_from_vanilla_chest", "basic_tier_upgrade", "basic_to_copper_tier_upgrade", "copper_to_iron_tier_upgrade", "iron_to_gold_tier_upgrade",
    "gold_to_diamond_tier_upgrade", "upgrade_base", "pickup_upgrade", "filter_upgrade", "void_upgrade", "compacting_upgrade", "hopper_upgrade", "stack_upgrade_tier_1",
    "stack_upgrade_tier_2", "controller", "storage_link", "storage_io", "packing_tape"].map((id) => `sophisticatedstorage:${id}`),
];
