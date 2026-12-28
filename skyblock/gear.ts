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
/** What a random tick adds to a pot on average, before the soil's speed: the yield of its tier's `pot` leaves. The drop stays first, where older worlds keep it. */
export const potYields = (tree: Tree): [item: string, count: number][] =>
  ([
    [tree.drop, tree.chance],
    [`sky_trees:${tree.id}_sapling`, SAPLING_CHANCE[0]],
    ["minecraft:oak_log", LOGS / LEAVES],
    ["minecraft:stick", STICK_CHANCE[0]],
    [`sky_trees:${tree.id}_leaves`, LEAF_CHANCE],
  ] as [string, number][]).map(([item, chance]) => [item, chance * TIERS[tree.tier].pot]);
/** Older worlds hold up to this many drops in the pot's `stored` state. Now it only says whether the pot is empty. */
export const POT_OLD_MAX = 7;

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
    "feeding_upgrade", "stack_upgrade_starter_tier", "stack_upgrade_tier_1_from_starter", "stack_upgrade_tier_2"].map((id) => `sophisticatedbackpacks:${id}`),
  ...["oak_barrel", "oak_chest", "oak_chest_from_vanilla_chest", "basic_tier_upgrade", "basic_to_copper_tier_upgrade", "copper_to_iron_tier_upgrade", "iron_to_gold_tier_upgrade",
    "gold_to_diamond_tier_upgrade", "upgrade_base", "pickup_upgrade", "filter_upgrade", "void_upgrade", "compacting_upgrade", "hopper_upgrade", "stack_upgrade_tier_1",
    "stack_upgrade_tier_2", "controller", "storage_link", "storage_io", "packing_tape"].map((id) => `sophisticatedstorage:${id}`),
];
