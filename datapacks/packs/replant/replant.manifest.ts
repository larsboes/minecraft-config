/**
 * Crops that replant themselves when broken. `soil` is the block the crop grows on;
 * the replant needs it under the empty spot. `seed` is the item one replant costs.
 */
export interface CropConfig {
  id: string;
  block: string;
  seed: string;
  soil: string;
}

export const CROPS: CropConfig[] = [
  { id: "wheat", block: "minecraft:wheat", seed: "minecraft:wheat_seeds", soil: "minecraft:farmland" },
  { id: "carrots", block: "minecraft:carrots", seed: "minecraft:carrot", soil: "minecraft:farmland" },
  { id: "potatoes", block: "minecraft:potatoes", seed: "minecraft:potato", soil: "minecraft:farmland" },
  { id: "beetroots", block: "minecraft:beetroots", seed: "minecraft:beetroot_seeds", soil: "minecraft:farmland" },
  { id: "nether_wart", block: "minecraft:nether_wart", seed: "minecraft:nether_wart", soil: "minecraft:soul_sand" },
];
