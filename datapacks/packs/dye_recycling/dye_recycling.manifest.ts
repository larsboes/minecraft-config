export interface DyeRecycleConfig {
  itemPrefixes: string[];
}

export const DYE_TYPES = [
  "white", "orange", "magenta", "light_blue", "yellow", "lime", "pink", "gray",
  "light_gray", "cyan", "purple", "blue", "brown", "green", "red", "black"
];

export const DYED_CATEGORIES = [
  { prefix: "terracotta", base: "minecraft:terracotta" },
  { prefix: "stained_glass", base: "minecraft:glass" },
  { prefix: "wool", base: "minecraft:white_wool" }
];
