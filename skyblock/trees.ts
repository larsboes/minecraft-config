/**
 * The resource trees, in progression order. This table drives the blocks, textures, recipes, loot
 * and the mod's Rust list.
 *
 * `drop` is what one leaf block gives, with `chance` per leaf.
 * A sapling is crafted from the `from` sapling ringed by eight `ring` items.
 */
export interface Tree {
  id: string;
  name: string;
  drop: string;
  chance: number;
  from: string;
  ring: string;
  /** Colour of the specks on the leaves and the sapling, RRGGBB. */
  color: string;
}

export const TREES: Tree[] = [
  { id: "dirt", name: "Dirt", drop: "minecraft:dirt", chance: 0.35, from: "minecraft:oak_sapling", ring: "minecraft:dirt", color: "8a5a3a" },
  { id: "stone", name: "Stone", drop: "minecraft:cobblestone", chance: 0.35, from: "sky_trees:dirt_sapling", ring: "minecraft:dirt", color: "8c8c8c" },
  { id: "sand", name: "Sand", drop: "minecraft:sand", chance: 0.3, from: "sky_trees:dirt_sapling", ring: "minecraft:cobblestone", color: "e3d6a0" },
  { id: "clay", name: "Clay", drop: "minecraft:clay_ball", chance: 0.3, from: "sky_trees:dirt_sapling", ring: "minecraft:sand", color: "9fa8b8" },
  { id: "coal", name: "Coal", drop: "minecraft:coal", chance: 0.2, from: "sky_trees:stone_sapling", ring: "minecraft:charcoal", color: "2b2b2b" },
  { id: "iron", name: "Iron", drop: "minecraft:raw_iron", chance: 0.15, from: "sky_trees:stone_sapling", ring: "minecraft:cobblestone", color: "d8af93" },
  { id: "copper", name: "Copper", drop: "minecraft:raw_copper", chance: 0.2, from: "sky_trees:stone_sapling", ring: "minecraft:raw_iron", color: "d9734a" },
  { id: "redstone", name: "Redstone", drop: "minecraft:redstone", chance: 0.25, from: "sky_trees:iron_sapling", ring: "minecraft:copper_ingot", color: "d01818" },
  { id: "osmium", name: "Osmium", drop: "mekanism:raw_osmium", chance: 0.12, from: "sky_trees:iron_sapling", ring: "minecraft:iron_ingot", color: "a9c6e8" },
  { id: "tin", name: "Tin", drop: "mekanism:raw_tin", chance: 0.12, from: "sky_trees:copper_sapling", ring: "minecraft:copper_ingot", color: "dfe3ea" },
  { id: "gold", name: "Gold", drop: "minecraft:raw_gold", chance: 0.1, from: "sky_trees:copper_sapling", ring: "mekanism:ingot_osmium", color: "f6cf3b" },
  { id: "lead", name: "Lead", drop: "mekanism:raw_lead", chance: 0.1, from: "sky_trees:osmium_sapling", ring: "mekanism:ingot_tin", color: "565d78" },
  { id: "lapis", name: "Lapis", drop: "minecraft:lapis_lazuli", chance: 0.2, from: "sky_trees:clay_sapling", ring: "minecraft:redstone", color: "2a52be" },
  { id: "quartz", name: "Quartz", drop: "minecraft:quartz", chance: 0.15, from: "sky_trees:sand_sapling", ring: "minecraft:gold_ingot", color: "f2ebe2" },
  { id: "certus", name: "Certus Quartz", drop: "ae2:certus_quartz_crystal", chance: 0.12, from: "sky_trees:quartz_sapling", ring: "minecraft:quartz", color: "9fdcf0" },
  { id: "sky_stone", name: "Sky Stone", drop: "ae2:sky_stone_block", chance: 0.12, from: "sky_trees:certus_sapling", ring: "minecraft:obsidian", color: "3a3f46" },
  { id: "diamond", name: "Diamond", drop: "minecraft:diamond", chance: 0.03, from: "sky_trees:gold_sapling", ring: "minecraft:lapis_block", color: "4aedd9" },
  { id: "fluorite", name: "Fluorite", drop: "mekanism:fluorite_gem", chance: 0.08, from: "sky_trees:lead_sapling", ring: "minecraft:lapis_lazuli", color: "7fe0b0" },
  { id: "uranium", name: "Uranium", drop: "mekanism:raw_uranium", chance: 0.06, from: "sky_trees:fluorite_sapling", ring: "mekanism:ingot_lead", color: "7fae4a" },
  // Mob drops and the way to the other dimensions. New trees go last: the position seeds the texture.
  { id: "leather", name: "Leather", drop: "minecraft:leather", chance: 0.12, from: "sky_trees:dirt_sapling", ring: "minecraft:wheat", color: "b0653a" },
  { id: "bone", name: "Bone", drop: "minecraft:bone", chance: 0.15, from: "sky_trees:stone_sapling", ring: "minecraft:bone_meal", color: "ece8d6" },
  { id: "slime", name: "Slime", drop: "minecraft:slime_ball", chance: 0.12, from: "sky_trees:clay_sapling", ring: "minecraft:sugar_cane", color: "7be05a" },
  { id: "gunpowder", name: "Gunpowder", drop: "minecraft:gunpowder", chance: 0.12, from: "sky_trees:coal_sapling", ring: "minecraft:flint", color: "6a6a6a" },
  { id: "obsidian", name: "Obsidian", drop: "minecraft:obsidian", chance: 0.1, from: "sky_trees:coal_sapling", ring: "minecraft:lapis_lazuli", color: "3b2459" },
  { id: "ender", name: "Ender", drop: "minecraft:ender_pearl", chance: 0.05, from: "sky_trees:quartz_sapling", ring: "minecraft:obsidian", color: "128a76" },
  { id: "blaze", name: "Blaze", drop: "minecraft:blaze_rod", chance: 0.05, from: "sky_trees:gold_sapling", ring: "minecraft:gunpowder", color: "ffab1f" },
];

/** One quest of the Quest Book, and one achievement. steps.ts says how to do it and what finishes it. */
export interface Quest {
  id: string;
  chapter: string;
  parent: string;
  /** The picture. */
  item: string;
  title: string;
  /** What it is good for. */
  how: string;
  goal?: boolean;
  /** Claimed once in the Quest Book. */
  xp: number;
  reward: [item: string, count: number][];
  /** The pack paid this one on completion before the book existed. */
  paidBefore?: true;
}

/** In the order of the book. The first open quest in QUESTS is the goal, unless the player picks another. */
export const CHAPTERS = [
  { id: "start", title: "First steps" },
  { id: "garden", title: "The garden" },
  { id: "machines", title: "Machines" },
  { id: "network", title: "The network" },
  { id: "beyond", title: "Beyond the void" },
  { id: "heart", title: "Heart of the Sky" },
];

export const QUESTS: Quest[] = [
  { id: "crook", chapter: "start", parent: "root", item: "sky_trees:crook", title: "By hook or by crook", how: "It gives more from every leaf, and string. Hold C to clear up to 64 leaves at once.", xp: 20, paidBefore: true, reward: [["minecraft:bone_meal", 16]] },
  { id: "dirt", chapter: "start", parent: "crook", item: "minecraft:dirt", title: "More ground", how: "Leaves drop resources here. Your first tree gives dirt.", xp: 20, reward: [["minecraft:bone_meal", 8]] },
  { id: "stone", chapter: "start", parent: "dirt", item: "minecraft:cobblestone", title: "Stone from leaves", how: "Every new sapling is an old one with eight things around it.", xp: 20, reward: [["minecraft:bread", 8]] },
  { id: "hammer", chapter: "start", parent: "stone", item: "sky_trees:stone_hammer", title: "Hammer time", how: "It crushes cobblestone to gravel, sand and dust.", xp: 20, paidBefore: true, reward: [["minecraft:lava_bucket", 1]] },
  { id: "sieve", chapter: "start", parent: "hammer", item: "sky_trees:sieve", title: "Sift the rubble", how: "It finds seeds, ores and gems in dirt, gravel, sand and dust.", xp: 20, reward: [["minecraft:gravel", 32]] },
  { id: "iron", chapter: "start", parent: "stone", item: "minecraft:raw_iron", title: "Metal fruit", how: "The next tree gives your first metal.", xp: 20, reward: [["minecraft:torch", 16]] },
  { id: "backpack", chapter: "start", parent: "crook", item: "sophisticatedbackpacks:backpack", title: "Room to carry", how: "More room for all those drops.", xp: 20, reward: [["minecraft:cooked_beef", 8]] },
  { id: "copper", chapter: "garden", parent: "iron", item: "minecraft:raw_copper", title: "Copper canopy", how: "You need it for redstone and the first machines.", xp: 40, reward: [["minecraft:redstone", 16]] },
  { id: "pot", chapter: "garden", parent: "hammer", item: "sky_trees:dirt_pot", title: "Trees in pots", how: "A pot grows a tree in one block and fills the hopper below it.", xp: 40, reward: [["minecraft:clay_ball", 16]] },
  { id: "leather", chapter: "garden", parent: "backpack", item: "minecraft:leather", title: "No cows harmed", how: "Leather grows on trees too.", xp: 40, reward: [["minecraft:golden_carrot", 8]] },
  { id: "island", chapter: "garden", parent: "leather", item: "sky_trees:meadow_island", title: "New neighbours", how: "It becomes a 9x9 island with animals. There are six kinds.", xp: 40, paidBefore: true, reward: [["minecraft:lead", 2]] },
  { id: "soil", chapter: "garden", parent: "island", item: "sky_trees:rich_soil", title: "Good dirt", how: "Use it on a pot. The tree grows twice as fast.", xp: 40, reward: [["minecraft:bone_block", 4]] },
  { id: "osmium", chapter: "garden", parent: "iron", item: "mekanism:raw_osmium", title: "Osmium orchard", how: "Mekanism's metal, for every machine.", xp: 40, reward: [["minecraft:iron_ingot", 8]] },
  { id: "obsidian", chapter: "garden", parent: "iron", item: "minecraft:obsidian", title: "Black bark", how: "Three trees lead to it. Ten obsidian and a flint and steel open the Nether.", xp: 40, reward: [["minecraft:flint_and_steel", 1]] },
  { id: "terminal", chapter: "machines", parent: "iron", item: "toms_storage:ts.storage_terminal", title: "One screen for all chests", how: "See and take everything in your chests from one screen. Cables reach further.", goal: true, xp: 60, paidBefore: true, reward: [["toms_storage:ts.inventory_cable", 16]] },
  { id: "auto_hammer", chapter: "machines", parent: "sieve", item: "sky_trees:auto_hammer", title: "Hands off", how: "A hopper on top feeds it, and the result goes into the container below.", xp: 60, reward: [["minecraft:cobblestone", 64]] },
  { id: "auto_sieve", chapter: "machines", parent: "auto_hammer", item: "sky_trees:auto_sieve", title: "Rubble in, ore out", how: "Stack auto hammers and an auto sieve above a chest, and feed cobblestone at the top.", goal: true, xp: 60, paidBefore: true, reward: [["minecraft:hopper", 4]] },
  { id: "power", chapter: "machines", parent: "osmium", item: "mekanismgenerators:heat_generator", title: "First power", how: "Machines need power, and this makes your first.", goal: true, xp: 60, paidBefore: true, reward: [["minecraft:bone_block", 8]] },
  { id: "infuser", chapter: "machines", parent: "power", item: "mekanism:metallurgic_infuser", title: "Infusion", how: "It makes steel, alloys and circuits.", xp: 60, reward: [["minecraft:redstone", 32]] },
  { id: "steel", chapter: "machines", parent: "infuser", item: "mekanism:ingot_steel", title: "Steel", how: "Two rounds in the infuser, then the furnace.", xp: 60, reward: [["minecraft:coal", 32]] },
  { id: "enrichment", chapter: "machines", parent: "steel", item: "mekanism:enrichment_chamber", title: "More from every leaf", how: "It gets more metal from raw ore.", goal: true, xp: 60, paidBefore: true, reward: [["minecraft:slime_ball", 4]] },
  { id: "certus", chapter: "network", parent: "power", item: "ae2:certus_quartz_crystal", title: "Certus without meteorites", how: "AE2 runs on this crystal. The way leads over gold and quartz.", xp: 90, reward: [["minecraft:quartz", 16]] },
  { id: "cube", chapter: "network", parent: "certus", item: "ae2:mysterious_cube", title: "The missing meteorite", how: "It holds the four presses that make processors.", xp: 90, reward: [["minecraft:experience_bottle", 8]] },
  { id: "inscriber", chapter: "network", parent: "cube", item: "ae2:inscriber", title: "Processors", how: "Processors are the brain of every AE2 block.", xp: 90, reward: [["minecraft:gold_ingot", 8]] },
  { id: "controller", chapter: "network", parent: "inscriber", item: "ae2:controller", title: "A network", how: "The heart of a storage network.", xp: 90, reward: [["minecraft:glowstone_dust", 32]] },
  { id: "drive", chapter: "network", parent: "controller", item: "ae2:drive", title: "One chest for everything", how: "All items in one place, with one screen to search them.", xp: 90, reward: [["minecraft:diamond", 2]] },
  { id: "autocraft", chapter: "network", parent: "drive", item: "ae2:pattern_provider", title: "Autocrafting", how: "The network crafts for you.", goal: true, xp: 90, paidBefore: true, reward: [["minecraft:glowstone", 8]] },
  { id: "ender", chapter: "beyond", parent: "obsidian", item: "minecraft:ender_pearl", title: "Pearls on branches", how: "No Endermen needed.", xp: 120, reward: [["minecraft:arrow", 32]] },
  { id: "eye", chapter: "beyond", parent: "ender", item: "minecraft:ender_eye", title: "It blinks", how: "You need five for the way to the End.", xp: 120, reward: [["minecraft:golden_apple", 2]] },
  { id: "living_soil", chapter: "beyond", parent: "eye", item: "sky_trees:living_soil", title: "It moves", how: "Use it on a pot. The tree grows four times as fast.", xp: 40, reward: [["minecraft:slime_ball", 8]] },
  { id: "end_gate", chapter: "beyond", parent: "eye", item: "sky_trees:end_gate", title: "A door in the void", how: "The portal can never be removed, so choose its place well.", xp: 120, reward: [["minecraft:ender_pearl", 8]] },
  { id: "end", chapter: "beyond", parent: "end_gate", item: "minecraft:end_stone", title: "The End", how: "Step through the gate.", goal: true, xp: 120, paidBefore: true, reward: [["minecraft:diamond", 8]] },
  { id: "earth_core", chapter: "heart", parent: "terminal", item: "sky_trees:earth_core", title: "Core of Earth", how: "The first of three cores: one of each block.", goal: true, xp: 300, reward: [["minecraft:experience_bottle", 16]] },
  { id: "life_core", chapter: "heart", parent: "eye", item: "sky_trees:life_core", title: "Core of Life", how: "The core of living things.", goal: true, xp: 300, reward: [["minecraft:experience_bottle", 16]] },
  { id: "machine_core", chapter: "heart", parent: "autocraft", item: "sky_trees:machine_core", title: "Core of Machines", how: "The biggest core. Let the network do the work.", goal: true, xp: 300, reward: [["minecraft:experience_bottle", 16]] },
  { id: "heart", chapter: "heart", parent: "machine_core", item: "sky_trees:heart_of_the_sky", title: "Heart of the Sky", how: "The last block. You have finished the pack.", goal: true, xp: 300, paidBefore: true, reward: [["minecraft:enchanted_golden_apple", 4], ["minecraft:firework_rocket", 64]] },
];
