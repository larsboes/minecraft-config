export interface StonecutterRecipe {
  id: string;
  ingredient: string;
  result: string;
  count: number;
}

const WOOD_TYPES = [
  "oak",
  "spruce",
  "birch",
  "jungle",
  "acacia",
  "dark_oak",
  "mangrove",
  "cherry",
  "bamboo",
  "crimson",
  "warped"
];

const STONE_VARIANTS = [
  { block: "stone", stairs: "stone_stairs" },
  { block: "cobblestone", stairs: "cobblestone_stairs" },
  { block: "mossy_cobblestone", stairs: "mossy_cobblestone_stairs" },
  { block: "stone_bricks", stairs: "stone_brick_stairs" },
  { block: "mossy_stone_bricks", stairs: "mossy_stone_brick_stairs" },
  { block: "granite", stairs: "granite_stairs" },
  { block: "polished_granite", stairs: "polished_granite_stairs" },
  { block: "diorite", stairs: "diorite_stairs" },
  { block: "polished_diorite", stairs: "polished_diorite_stairs" },
  { block: "andesite", stairs: "andesite_stairs" },
  { block: "polished_andesite", stairs: "polished_andesite_stairs" },
  { block: "deepslate", stairs: "cobbled_deepslate_stairs" },
  { block: "cobbled_deepslate", stairs: "cobbled_deepslate_stairs" },
  { block: "polished_deepslate", stairs: "polished_deepslate_stairs" },
  { block: "deepslate_bricks", stairs: "deepslate_brick_stairs" },
  { block: "deepslate_tiles", stairs: "deepslate_tile_stairs" },
  { block: "blackstone", stairs: "blackstone_stairs" },
  { block: "polished_blackstone", stairs: "polished_blackstone_stairs" },
  { block: "polished_blackstone_bricks", stairs: "polished_blackstone_brick_stairs" },
  { block: "sandstone", stairs: "sandstone_stairs" },
  { block: "red_sandstone", stairs: "red_sandstone_stairs" },
  { block: "prismarine", stairs: "prismarine_stairs" },
  { block: "prismarine_bricks", stairs: "prismarine_brick_stairs" },
  { block: "dark_prismarine", stairs: "dark_prismarine_stairs" },
  { block: "nether_bricks", stairs: "nether_brick_stairs" },
  { block: "red_nether_bricks", stairs: "red_nether_brick_stairs" },
  { block: "end_stone_bricks", stairs: "end_stone_brick_stairs" },
  { block: "purpur_block", stairs: "purpur_stairs" },
  { block: "quartz_block", stairs: "quartz_stairs" },
  { block: "mud_bricks", stairs: "mud_brick_stairs" }
];

const STONECUTTER_RECIPES: StonecutterRecipe[] = [];

// 1. Wood Cutting (Logs to Planks/Stairs/Slabs/Doors/Fences/Trapdoors)
for (const wood of WOOD_TYPES) {
  const log = wood === "bamboo" ? "bamboo_block" : wood === "crimson" || wood === "warped" ? `${wood}_stem` : `${wood}_log`;
  const planks = wood === "bamboo" ? "bamboo_planks" : `${wood}_planks`;
  const slab = wood === "bamboo" ? "bamboo_slab" : `${wood}_slab`;
  const stairs = wood === "bamboo" ? "bamboo_stairs" : `${wood}_stairs`;
  const fence = wood === "bamboo" ? "bamboo_fence" : `${wood}_fence`;
  const fenceGate = wood === "bamboo" ? "bamboo_fence_gate" : `${wood}_fence_gate`;
  const door = wood === "bamboo" ? "bamboo_door" : `${wood}_door`;
  const trapdoor = wood === "bamboo" ? "bamboo_trapdoor" : `${wood}_trapdoor`;

  STONECUTTER_RECIPES.push(
    { id: `${wood}_planks_from_log`, ingredient: `minecraft:${log}`, result: `minecraft:${planks}`, count: 4 },
    { id: `${wood}_slab_from_log`, ingredient: `minecraft:${log}`, result: `minecraft:${slab}`, count: 8 },
    { id: `${wood}_stairs_from_log`, ingredient: `minecraft:${log}`, result: `minecraft:${stairs}`, count: 4 },
    { id: `${wood}_fence_from_log`, ingredient: `minecraft:${log}`, result: `minecraft:${fence}`, count: 4 },
    { id: `${wood}_fence_gate_from_log`, ingredient: `minecraft:${log}`, result: `minecraft:${fenceGate}`, count: 2 },
    { id: `${wood}_door_from_log`, ingredient: `minecraft:${log}`, result: `minecraft:${door}`, count: 3 },
    { id: `${wood}_trapdoor_from_log`, ingredient: `minecraft:${log}`, result: `minecraft:${trapdoor}`, count: 4 }
  );

  // Planks to sub-components
  STONECUTTER_RECIPES.push(
    { id: `${wood}_slab_from_planks`, ingredient: `minecraft:${planks}`, result: `minecraft:${slab}`, count: 2 },
    { id: `${wood}_stairs_from_planks`, ingredient: `minecraft:${planks}`, result: `minecraft:${stairs}`, count: 1 },
    { id: `${wood}_fence_from_planks`, ingredient: `minecraft:${planks}`, result: `minecraft:${fence}`, count: 1 },
    { id: `${wood}_fence_gate_from_planks`, ingredient: `minecraft:${planks}`, result: `minecraft:${fenceGate}`, count: 1 },
    { id: `${wood}_door_from_planks`, ingredient: `minecraft:${planks}`, result: `minecraft:${door}`, count: 1 },
    { id: `${wood}_trapdoor_from_planks`, ingredient: `minecraft:${planks}`, result: `minecraft:${trapdoor}`, count: 1 }
  );

  // Wood Uncrafting (Recycling)
  STONECUTTER_RECIPES.push(
    { id: `${wood}_planks_from_slabs`, ingredient: `minecraft:${slab}`, result: `minecraft:${planks}`, count: 1 },
    { id: `${wood}_planks_from_stairs`, ingredient: `minecraft:${stairs}`, result: `minecraft:${planks}`, count: 1 }
  );
}

// 2. Stone & Brick Uncrafting
for (const s of STONE_VARIANTS) {
  STONECUTTER_RECIPES.push(
    { id: `${s.block}_from_stairs`, ingredient: `minecraft:${s.stairs}`, result: `minecraft:${s.block}`, count: 1 }
  );
}

// 3. Raw Block Dismantling. Quartz, nether bricks, glowstone and prismarine belong to
// block_deconstruction and block_crushing; listing them here showed each twice.
STONECUTTER_RECIPES.push(
  { id: "string_from_white_wool", ingredient: "minecraft:white_wool", result: "minecraft:string", count: 4 },
  { id: "clay_ball_from_clay", ingredient: "minecraft:clay", result: "minecraft:clay_ball", count: 4 },
  { id: "brick_from_bricks", ingredient: "minecraft:bricks", result: "minecraft:brick", count: 4 }
);

export { STONECUTTER_RECIPES };
