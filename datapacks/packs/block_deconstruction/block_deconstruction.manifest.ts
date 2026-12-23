export interface DeconstructRecipe {
  id: string;
  ingredient: string;
  result: string;
  count: number;
}

export const DECONSTRUCT_RECIPES: DeconstructRecipe[] = [
  { id: "glowstone_dust_from_glowstone", ingredient: "minecraft:glowstone", result: "minecraft:glowstone_dust", count: 4 },
  { id: "amethyst_shard_from_amethyst_block", ingredient: "minecraft:amethyst_block", result: "minecraft:amethyst_shard", count: 4 },
  { id: "prismarine_shard_from_prismarine", ingredient: "minecraft:prismarine", result: "minecraft:prismarine_shard", count: 4 },
  { id: "nether_brick_from_nether_bricks", ingredient: "minecraft:nether_bricks", result: "minecraft:nether_brick", count: 4 },
  { id: "red_nether_brick_from_red_nether_bricks", ingredient: "minecraft:red_nether_bricks", result: "minecraft:nether_brick", count: 2 },
  { id: "honeycomb_from_honeycomb_block", ingredient: "minecraft:honeycomb_block", result: "minecraft:honeycomb", count: 4 }
];
