/** Automation, pot soils, islands and the final goal. Like trees.ts, this only holds data. */
type Recipe = { pattern: string[]; key: Record<string, string> };

/** Blocks that process whatever a hopper puts in, and hand the result to the container below. */
export const MACHINES: ({ id: "auto_hammer" | "auto_sieve"; name: string; side: string; top: string } & Recipe)[] = [
  {
    id: "auto_hammer",
    name: "Auto Hammer",
    side: "minecraft:block/blast_furnace_side",
    top: "minecraft:block/gravel",
    pattern: ["IHI", "RTR", "IPI"],
    key: { I: "minecraft:iron_ingot", H: "minecraft:hopper", R: "minecraft:redstone", T: "sky_trees:iron_hammer", P: "minecraft:piston" },
  },
  {
    id: "auto_sieve",
    name: "Auto Sieve",
    side: "minecraft:block/barrel_side",
    top: "sky_trees:block/dust",
    pattern: ["IHI", "RVR", "IPI"],
    key: { I: "minecraft:iron_ingot", H: "minecraft:hopper", R: "minecraft:redstone", V: "sky_trees:sieve", P: "minecraft:piston" },
  },
];

/** Used on a pot. `speed` multiplies its growth, and `top` is what one sees in the pot. Order is the pot's `soil` state, from 1. */
export const SOILS: ({ id: string; name: string; speed: number; pot: string; top: string; color: string; count: number } & Recipe)[] = [
  {
    id: "rich_soil",
    name: "Rich Pot Soil",
    speed: 2,
    pot: "minecraft:block/yellow_terracotta",
    top: "minecraft:block/podzol_top",
    color: "6b4a24",
    count: 1,
    pattern: ["BDB", "DSD", "BDB"],
    key: { B: "minecraft:bone_block", D: "minecraft:dirt", S: "minecraft:slime_ball" },
  },
  {
    id: "living_soil",
    name: "Living Pot Soil",
    speed: 4,
    pot: "minecraft:block/purple_terracotta",
    top: "minecraft:block/mycelium_top",
    color: "7a3fa0",
    count: 2,
    pattern: ["RPR", "GDG", "RBR"],
    key: { R: "sky_trees:rich_soil", P: "minecraft:ender_pearl", G: "minecraft:glowstone", D: "minecraft:diamond", B: "minecraft:blaze_rod" },
  },
];

/** Keeps monsters away. Its reach is `TORCH_REACH` in mod/src/torch.rs. */
export const MEGA_TORCH: Recipe & { id: string; name: string } = {
  id: "mega_torch",
  name: "Mega Torch",
  pattern: ["TTT", "GSG", "LLL"],
  key: { T: "minecraft:torch", G: "minecraft:gold_ingot", S: "minecraft:glowstone", L: "#minecraft:logs" },
};

export interface Island {
  id: string;
  name: string;
  biome: string;
  /** Top layer, then the two layers below it. */
  ground: string;
  base: string;
  /** Block textures of the item. */
  top: string;
  side: string;
  /** The middle of the recipe. */
  center: string;
  feature: string;
  /** Blocks beside the tree, on the ground. */
  plants: string[];
  animals: string[];
}

export const ISLANDS: Island[] = [
  { id: "meadow", name: "Meadow", biome: "minecraft:meadow", ground: "minecraft:grass_block", base: "minecraft:dirt", top: "minecraft:block/hay_block_top", side: "minecraft:block/dirt", center: "minecraft:hay_block", feature: "minecraft:birch", plants: ["minecraft:cornflower", "minecraft:oxeye_daisy"], animals: ["minecraft:cow", "minecraft:cow", "minecraft:sheep", "minecraft:sheep", "minecraft:chicken", "minecraft:chicken"] },
  { id: "cherry", name: "Cherry Grove", biome: "minecraft:cherry_grove", ground: "minecraft:grass_block", base: "minecraft:dirt", top: "minecraft:block/cherry_leaves", side: "minecraft:block/dirt", center: "minecraft:apple", feature: "minecraft:cherry", plants: ["minecraft:pink_petals"], animals: ["minecraft:pig", "minecraft:pig", "minecraft:bee", "minecraft:bee"] },
  { id: "desert", name: "Desert", biome: "minecraft:desert", ground: "minecraft:sand", base: "minecraft:sandstone", top: "minecraft:block/sand", side: "minecraft:block/sandstone", center: "minecraft:cactus", feature: "minecraft:cactus", plants: ["minecraft:dead_bush"], animals: ["minecraft:rabbit", "minecraft:rabbit", "minecraft:camel", "minecraft:camel"] },
  { id: "jungle", name: "Jungle", biome: "minecraft:jungle", ground: "minecraft:grass_block", base: "minecraft:dirt", top: "minecraft:block/melon_top", side: "minecraft:block/dirt", center: "minecraft:melon", feature: "minecraft:jungle_tree", plants: ["minecraft:bamboo", "minecraft:fern"], animals: ["minecraft:parrot", "minecraft:parrot", "minecraft:ocelot", "minecraft:ocelot"] },
  { id: "swamp", name: "Swamp", biome: "minecraft:swamp", ground: "minecraft:grass_block", base: "minecraft:mud", top: "minecraft:block/mud", side: "minecraft:block/mud", center: "minecraft:slime_ball", feature: "minecraft:swamp_oak", plants: ["minecraft:blue_orchid", "minecraft:brown_mushroom"], animals: ["minecraft:frog", "minecraft:frog"] },
  { id: "mushroom", name: "Mushroom", biome: "minecraft:mushroom_fields", ground: "minecraft:mycelium", base: "minecraft:dirt", top: "minecraft:block/mycelium_top", side: "minecraft:block/mycelium_side", center: "minecraft:red_mushroom", feature: "minecraft:huge_red_mushroom", plants: ["minecraft:red_mushroom"], animals: ["minecraft:mooshroom", "minecraft:mooshroom"] },
];

/** Three cores of nine different things each, so the final block needs the whole factory. */
export const CORES: { id: string; name: string; color: string; parts: string[] }[] = [
  {
    id: "earth_core",
    name: "Core of Earth",
    color: "d9a441",
    parts: ["minecraft:coal_block", "minecraft:iron_block", "minecraft:copper_block", "minecraft:gold_block", "minecraft:diamond_block", "minecraft:redstone_block", "minecraft:lapis_block", "minecraft:quartz_block", "minecraft:bricks"],
  },
  {
    id: "machine_core",
    name: "Core of Machines",
    color: "5fb7e8",
    parts: ["mekanism:block_osmium", "mekanism:block_tin", "mekanism:block_lead", "mekanism:block_uranium", "mekanism:ultimate_control_circuit", "mekanism:block_fluorite", "mekanism:block_steel", "ae2:fluix_block", "ae2:64k_crafting_storage"],
  },
  {
    id: "life_core",
    name: "Core of Life",
    color: "79d45a",
    parts: ["minecraft:bone_block", "minecraft:slime_block", "minecraft:leather", "minecraft:tnt", "sky_trees:living_soil", "minecraft:obsidian", "minecraft:ender_eye", "minecraft:blaze_rod", "ae2:sky_stone_block"],
  },
];
export const HEART: Recipe & { id: string; name: string } = {
  id: "heart_of_the_sky",
  name: "Heart of the Sky",
  pattern: [" N ", "EML", " D "],
  key: { N: "minecraft:nether_star", E: "sky_trees:earth_core", M: "sky_trees:machine_core", L: "sky_trees:life_core", D: "minecraft:dragon_breath" },
};

/** One seal per part of the pack, made of its best things. Together they need every mod that adds items. */
export const SEALS: { id: string; name: string; color: string; parts: string[] }[] = [
  {
    id: "orchard_seal",
    name: "Seal of the Orchard",
    color: "7fc65a",
    parts: ["minecraft:netherite_ingot", "minecraft:echo_shard", "minecraft:sponge", "minecraft:phantom_membrane", "minecraft:emerald_block", "minecraft:amethyst_block", "minecraft:honeycomb_block", "minecraft:blue_ice", "minecraft:prismarine_bricks"],
  },
  {
    id: "kitchen_seal",
    name: "Seal of the Kitchen",
    color: "e8944a",
    parts: ["farmersdelight:roast_chicken_block", "farmersdelight:stuffed_pumpkin_block", "farmersdelight:shepherds_pie_block", "farmersdelight:honey_glazed_ham_block", "farmersdelight:apple_pie", "farmersdelight:hamburger", "farmersdelight:beef_stew", "farmersdelight:ratatouille", "farmersdelight:diamond_knife"],
  },
  {
    id: "builder_seal",
    name: "Seal of the Builder",
    color: "c9a26b",
    parts: ["constructionstick:netherite_stick", "constructionstick:template_angel", "elevatorid:elevator_white", "sky_trees:mega_torch", "minecraft:lodestone", "minecraft:crafter", "sky_trees:diamond_hammer", "sky_trees:jungle_island", "sky_trees:mushroom_island"],
  },
  {
    id: "storage_seal",
    name: "Seal of the Vault",
    color: "a9743f",
    parts: ["sophisticatedstorage:diamond_to_netherite_tier_upgrade", "sophisticatedbackpacks:stack_upgrade_tier_3", "sophisticatedbackpacks:advanced_magnet_upgrade", "sophisticatedbackpacks:advanced_feeding_upgrade", "sophisticatedbackpacks:advanced_void_upgrade", "sophisticatedstorage:controller", "toms_storage:ts.crafting_terminal", "toms_storage:ts.adv_wireless_terminal", "minecraft:ender_chest"],
  },
  {
    id: "hunter_seal",
    name: "Seal of the Hunter",
    color: "c0504d",
    parts: ["hostilenetworks:sim_chamber", "hostilenetworks:loot_fabricator", "apothic_spawners:spawner", "minecraft:totem_of_undying", "minecraft:creeper_head", "minecraft:skeleton_skull", "minecraft:wither_skeleton_skull", "minecraft:dragon_breath", "minecraft:shulker_shell"],
  },
  {
    id: "power_seal",
    name: "Seal of Power",
    color: "f2d14a",
    parts: ["powah:crystal_nitro", "powah:energy_cell_spirited", "powah:solar_panel_spirited", "powah:battery_spirited", "powah:reactor_spirited", "powah:blazing_crystal_block", "powah:uraninite_block", "fluxnetworks:herculean_flux_storage", "fluxnetworks:flux_controller"],
  },
  {
    id: "network_seal",
    name: "Seal of the Network",
    color: "8a6fe0",
    parts: ["ae2:controller", "ae2:quantum_ring", "ae2:quantum_link", "ae2:wireless_crafting_terminal", "ae2:item_storage_cell_64k", "ae2:molecular_assembler", "ae2:pattern_provider", "ae2:spatial_pylon", "ae2:dense_energy_cell"],
  },
  {
    id: "machine_seal",
    name: "Seal of the Machines",
    color: "7fb3c8",
    parts: ["mekanism:atomic_disassembler", "mekanism:ultimate_energy_cube", "mekanism:ultimate_smelting_factory", "mekanism:quantum_entangloporter", "mekanism:digital_miner", "mekanism:robit", "mekanismgenerators:advanced_solar_generator", "mekanism:ingot_refined_glowstone", "mekanism:ingot_refined_obsidian"],
  },
];
/** Right-click it to fly. The Heart of the Sky in the middle, the seals around it. */
export const CROWN: Recipe & { id: string; name: string } = {
  id: "sky_crown",
  name: "Crown of the Sky",
  pattern: ["OKB", "SHP", "UNM"],
  key: { O: "sky_trees:orchard_seal", K: "sky_trees:kitchen_seal", B: "sky_trees:builder_seal", S: "sky_trees:storage_seal", H: "sky_trees:heart_of_the_sky", P: "sky_trees:power_seal", U: "sky_trees:hunter_seal", N: "sky_trees:network_seal", M: "sky_trees:machine_seal" },
};

/** The port of Hostile Neural Networks has no way yet to get its models. A drop of the monster around a framework makes one. */
export const FRAMEWORK: Recipe = {
  pattern: ["SRS", "RGR", "SRS"],
  key: { S: "minecraft:smooth_stone", R: "minecraft:redstone", G: "minecraft:gold_ingot" },
};
/** What a model knows at the start: enough to work, the first of the mod's useful tiers. */
export const MODEL_DATA = 6;
export const MODELS: { id: string; name: string; ring: string }[] = [
  { id: "zombie", name: "Zombie", ring: "minecraft:rotten_flesh" },
  { id: "skeleton", name: "Skeleton", ring: "minecraft:bone" },
  { id: "creeper", name: "Creeper", ring: "minecraft:gunpowder" },
  { id: "spider", name: "Spider", ring: "minecraft:string" },
  { id: "witch", name: "Witch", ring: "minecraft:glass_bottle" },
  { id: "guardian", name: "Guardian", ring: "minecraft:prismarine_shard" },
  { id: "enderman", name: "Enderman", ring: "minecraft:ender_pearl" },
  { id: "blaze", name: "Blaze", ring: "minecraft:blaze_rod" },
  { id: "ghast", name: "Ghast", ring: "minecraft:ghast_tear" },
  { id: "wither_skeleton", name: "Wither Skeleton", ring: "minecraft:coal_block" },
  { id: "shulker", name: "Shulker", ring: "minecraft:shulker_shell" },
  { id: "evoker", name: "Evoker", ring: "minecraft:emerald_block" },
  { id: "ender_dragon", name: "Ender Dragon", ring: "minecraft:dragon_breath" },
];
