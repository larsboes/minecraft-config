export interface BrewerDropConfig {
  mob: string;
  items: { name: string; weight: number; min?: number; max?: number }[];
}

export const BREWER_MOBS: BrewerDropConfig[] = [
  {
    mob: "witch",
    items: [
      { name: "minecraft:ghast_tear", weight: 5, min: 1, max: 2 },
      { name: "minecraft:phantom_membrane", weight: 5, min: 1, max: 2 },
      { name: "minecraft:glistering_melon_slice", weight: 10, min: 1, max: 3 },
      { name: "minecraft:blaze_powder", weight: 10, min: 1, max: 3 },
      { name: "minecraft:dragon_breath", weight: 2, min: 1, max: 1 },
      { name: "minecraft:glass_bottle", weight: 20, min: 1, max: 4 }
    ]
  },
  {
    mob: "drowned",
    items: [
      { name: "minecraft:copper_ingot", weight: 15, min: 1, max: 3 },
      { name: "minecraft:nautilus_shell", weight: 5, min: 1, max: 1 },
      { name: "minecraft:gold_nugget", weight: 10, min: 1, max: 4 }
    ]
  },
  {
    mob: "husk",
    items: [
      { name: "minecraft:sand", weight: 20, min: 1, max: 4 },
      { name: "minecraft:gold_nugget", weight: 10, min: 1, max: 3 }
    ]
  },
  {
    mob: "stray",
    items: [
      { name: "minecraft:packed_ice", weight: 15, min: 1, max: 2 },
      { name: "minecraft:lapis_lazuli", weight: 10, min: 1, max: 3 }
    ]
  }
];
