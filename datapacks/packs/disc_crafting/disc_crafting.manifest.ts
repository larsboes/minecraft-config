export interface DiscRecipe {
  id: string;
  result: string;
  ingredients: string[];
}

export const DISC_RECIPES: DiscRecipe[] = [
  {
    id: "pigstep",
    result: "minecraft:music_disc_pigstep",
    ingredients: ["minecraft:disc_fragment_5", "minecraft:gold_ingot", "minecraft:netherite_scrap"]
  },
  {
    id: "otherside",
    result: "minecraft:music_disc_otherside",
    ingredients: ["minecraft:disc_fragment_5", "minecraft:amethyst_shard", "minecraft:lapis_lazuli"]
  },
  {
    id: "relic",
    result: "minecraft:music_disc_relic",
    ingredients: ["minecraft:disc_fragment_5", "minecraft:amethyst_shard", "minecraft:copper_ingot"]
  },
  {
    id: "creator",
    result: "minecraft:music_disc_creator",
    ingredients: ["minecraft:disc_fragment_5", "minecraft:amethyst_shard", "minecraft:gold_ingot"]
  },
  {
    id: "precipice",
    result: "minecraft:music_disc_precipice",
    ingredients: ["minecraft:disc_fragment_5", "minecraft:amethyst_shard", "minecraft:breeze_rod"]
  }
];
