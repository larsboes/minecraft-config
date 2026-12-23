export interface DeepslateOre {
  block: string;
  drop: string;
  min: number;
  max: number;
}

export const DEEPSLATE_ORES: DeepslateOre[] = [
  { block: "deepslate_coal_ore", drop: "minecraft:coal", min: 2, max: 4 },
  { block: "deepslate_iron_ore", drop: "minecraft:raw_iron", min: 2, max: 4 },
  { block: "deepslate_copper_ore", drop: "minecraft:raw_copper", min: 4, max: 8 },
  { block: "deepslate_gold_ore", drop: "minecraft:raw_gold", min: 2, max: 4 },
  { block: "deepslate_diamond_ore", drop: "minecraft:diamond", min: 1, max: 2 },
  { block: "deepslate_emerald_ore", drop: "minecraft:emerald", min: 2, max: 4 },
  { block: "deepslate_lapis_ore", drop: "minecraft:lapis_lazuli", min: 6, max: 12 },
  { block: "deepslate_redstone_ore", drop: "minecraft:redstone", min: 6, max: 10 }
];
