export interface BarterTrade {
  name: string;
  weight: number;
  min?: number;
  max?: number;
}

export const BARTER_TRADES: BarterTrade[] = [
  { name: "minecraft:ender_pearl", weight: 10, min: 2, max: 4 },
  { name: "minecraft:crying_obsidian", weight: 10, min: 1, max: 3 },
  { name: "minecraft:obsidian", weight: 10, min: 1, max: 3 },
  { name: "minecraft:fire_charge", weight: 10, min: 2, max: 4 },
  { name: "minecraft:soul_sand", weight: 10, min: 2, max: 6 },
  { name: "minecraft:quartz", weight: 15, min: 4, max: 12 },
  { name: "minecraft:magma_cream", weight: 10, min: 1, max: 3 },
  { name: "minecraft:gold_nugget", weight: 15, min: 4, max: 16 }
];
