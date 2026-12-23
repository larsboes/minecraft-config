export interface TimberConfig {
  /** Most logs one chop fells, the broken log not counted. A large jungle tree has about 100. */
  maxLogsPerChop: number;
}

export const TIMBER_CONFIG: TimberConfig = {
  maxLogsPerChop: 160,
};

/** Axes in 26.3 with their `minecraft:max_damage` (from the 26.3 data generator's item report). */
export const AXES = [
  { item: "minecraft:wooden_axe", maxDamage: 59 },
  { item: "minecraft:stone_axe", maxDamage: 131 },
  { item: "minecraft:copper_axe", maxDamage: 190 },
  { item: "minecraft:iron_axe", maxDamage: 250 },
  { item: "minecraft:golden_axe", maxDamage: 32 },
  { item: "minecraft:diamond_axe", maxDamage: 1561 },
  { item: "minecraft:netherite_axe", maxDamage: 2031 },
] as const;

/**
 * What replants a felled tree's stump: the sapling for each log, and the soil it needs under it.
 * Dark oak and pale oak grow only from four saplings in a square, so they are not replanted.
 */
export const REPLANT = [
  { log: "oak_log", sapling: "oak_sapling", soil: "#minecraft:dirt" },
  { log: "spruce_log", sapling: "spruce_sapling", soil: "#minecraft:dirt" },
  { log: "birch_log", sapling: "birch_sapling", soil: "#minecraft:dirt" },
  { log: "jungle_log", sapling: "jungle_sapling", soil: "#minecraft:dirt" },
  { log: "acacia_log", sapling: "acacia_sapling", soil: "#minecraft:dirt" },
  { log: "cherry_log", sapling: "cherry_sapling", soil: "#minecraft:dirt" },
  { log: "poplar_log", sapling: "poplar_sapling", soil: "#minecraft:dirt" },
  { log: "mangrove_log", sapling: "mangrove_propagule", soil: "#minecraft:dirt" },
  { log: "crimson_stem", sapling: "crimson_fungus", soil: "#minecraft:nylium" },
  { log: "warped_stem", sapling: "warped_fungus", soil: "#minecraft:nylium" },
] as const;

/**
 * timber.mode per player: when a chop fells the tree. Unset is 0. The utility pack's Settings
 * and the Sack UI mod set it.
 */
export const MODES = { always: 0, sneaking: 1, off: 2 } as const;
