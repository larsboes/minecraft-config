export interface RecyclingItem {
  id: string;
  gear: string;
  result: string;
  count: number;
}

export const RECYCLING_ITEMS: RecyclingItem[] = [
  // Iron Gear
  { id: "iron_sword", gear: "minecraft:iron_sword", result: "minecraft:iron_ingot", count: 1 },
  { id: "iron_pickaxe", gear: "minecraft:iron_pickaxe", result: "minecraft:iron_ingot", count: 2 },
  { id: "iron_axe", gear: "minecraft:iron_axe", result: "minecraft:iron_ingot", count: 2 },
  { id: "iron_shovel", gear: "minecraft:iron_shovel", result: "minecraft:iron_ingot", count: 1 },
  { id: "iron_hoe", gear: "minecraft:iron_hoe", result: "minecraft:iron_ingot", count: 1 },
  { id: "iron_helmet", gear: "minecraft:iron_helmet", result: "minecraft:iron_ingot", count: 3 },
  { id: "iron_chestplate", gear: "minecraft:iron_chestplate", result: "minecraft:iron_ingot", count: 5 },
  { id: "iron_leggings", gear: "minecraft:iron_leggings", result: "minecraft:iron_ingot", count: 4 },
  { id: "iron_boots", gear: "minecraft:iron_boots", result: "minecraft:iron_ingot", count: 2 },

  // Diamond Gear
  { id: "diamond_sword", gear: "minecraft:diamond_sword", result: "minecraft:diamond", count: 1 },
  { id: "diamond_pickaxe", gear: "minecraft:diamond_pickaxe", result: "minecraft:diamond", count: 2 },
  { id: "diamond_axe", gear: "minecraft:diamond_axe", result: "minecraft:diamond", count: 2 },
  { id: "diamond_helmet", gear: "minecraft:diamond_helmet", result: "minecraft:diamond", count: 3 },
  { id: "diamond_chestplate", gear: "minecraft:diamond_chestplate", result: "minecraft:diamond", count: 5 },
  { id: "diamond_leggings", gear: "minecraft:diamond_leggings", result: "minecraft:diamond", count: 4 },
  { id: "diamond_boots", gear: "minecraft:diamond_boots", result: "minecraft:diamond", count: 2 }
];
