export interface CrushingRecipe {
  id: string;
  ingredient: string;
  result: string;
  count: number;
}

export const CRUSHING_RECIPES: CrushingRecipe[] = [
  { id: "gravel_from_cobblestone", ingredient: "minecraft:cobblestone", result: "minecraft:gravel", count: 1 },
  { id: "sand_from_gravel", ingredient: "minecraft:gravel", result: "minecraft:sand", count: 1 },
  { id: "sand_from_sandstone", ingredient: "minecraft:sandstone", result: "minecraft:sand", count: 4 },
  { id: "red_sand_from_red_sandstone", ingredient: "minecraft:red_sandstone", result: "minecraft:red_sand", count: 4 },
  { id: "quartz_from_quartz_block", ingredient: "minecraft:quartz_block", result: "minecraft:quartz", count: 4 }
];
