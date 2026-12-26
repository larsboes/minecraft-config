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

/** One step of the Quest Book: done when `item` enters the inventory. */
export interface Quest {
  id: string;
  chapter: string;
  parent: string;
  item: string;
  title: string;
  how: string;
  goal?: boolean;
  /** Claimed once in the Quest Book. */
  xp: number;
  reward: [item: string, count: number][];
  /** The pack paid this one on completion before the book existed. */
  paidBefore?: true;
}

/** In the order of the book. The first open quest in QUESTS is shown as the next one. */
export const CHAPTERS = [
  { id: "start", title: "First steps" },
  { id: "garden", title: "The garden" },
  { id: "machines", title: "Machines" },
  { id: "network", title: "The network" },
  { id: "beyond", title: "Beyond the void" },
  { id: "heart", title: "Heart of the Sky" },
];

export const QUESTS: Quest[] = [
  { id: "dirt", chapter: "start", parent: "root", item: "minecraft:dirt", title: "More ground", how: "Grow the dirt sapling from the chest. Its leaves drop dirt.", xp: 20, reward: [["minecraft:bone_meal", 8]] },
  { id: "stone", chapter: "start", parent: "dirt", item: "minecraft:cobblestone", title: "Stone from leaves", how: "Ring a dirt sapling with eight dirt to craft a stone sapling.", xp: 20, reward: [["minecraft:bread", 8]] },
  { id: "iron", chapter: "start", parent: "stone", item: "minecraft:raw_iron", title: "Metal fruit", how: "Ring a stone sapling with cobblestone.", xp: 20, reward: [["minecraft:torch", 16]] },
  { id: "crook", chapter: "start", parent: "root", item: "sky_trees:crook", title: "By hook or by crook", how: "Craft a crook from four sticks. It gives more from every leaf, and string. Hold C to clear up to 64 leaves at once.", xp: 20, paidBefore: true, reward: [["minecraft:bone_meal", 16]] },
  { id: "hammer", chapter: "start", parent: "stone", item: "sky_trees:stone_hammer", title: "Hammer time", how: "Craft a stone hammer. It crushes cobblestone to gravel, sand and dust.", xp: 20, paidBefore: true, reward: [["minecraft:lava_bucket", 1]] },
  { id: "sieve", chapter: "start", parent: "hammer", item: "sky_trees:sieve", title: "Sift the rubble", how: "Craft a sieve. Right-click it with dirt, gravel, sand or dust.", xp: 20, reward: [["minecraft:gravel", 32]] },
  { id: "backpack", chapter: "start", parent: "crook", item: "sophisticatedbackpacks:backpack", title: "Room to carry", how: "Craft a backpack from string, planks and a chest.", xp: 20, reward: [["minecraft:cooked_beef", 8]] },
  { id: "pot", chapter: "garden", parent: "hammer", item: "minecraft:brick", title: "Trees in pots", how: "Smelt clay to bricks and pot a sapling. A hopper below collects its drops.", xp: 40, reward: [["minecraft:clay_ball", 16]] },
  { id: "soil", chapter: "garden", parent: "pot", item: "sky_trees:rich_soil", title: "Good dirt", how: "Craft rich soil and use it on a pot. The tree grows twice as fast.", xp: 40, reward: [["minecraft:bone_block", 4]] },
  { id: "living_soil", chapter: "garden", parent: "soil", item: "sky_trees:living_soil", title: "It moves", how: "Craft living soil and use it on a pot. The tree grows four times as fast.", xp: 40, reward: [["minecraft:slime_ball", 8]] },
  { id: "leather", chapter: "garden", parent: "backpack", item: "minecraft:leather", title: "No cows harmed", how: "Sift dirt for seeds, then ring a dirt sapling with wheat.", xp: 40, reward: [["minecraft:golden_carrot", 8]] },
  { id: "copper", chapter: "garden", parent: "iron", item: "minecraft:raw_copper", title: "Copper canopy", how: "Ring a stone sapling with raw iron.", xp: 40, reward: [["minecraft:redstone", 16]] },
  { id: "osmium", chapter: "garden", parent: "iron", item: "mekanism:raw_osmium", title: "Osmium orchard", how: "Ring an iron sapling with iron ingots.", xp: 40, reward: [["minecraft:iron_ingot", 8]] },
  { id: "obsidian", chapter: "garden", parent: "iron", item: "minecraft:obsidian", title: "Black bark", how: "Ring a coal sapling with lapis. Ten obsidian and a flint and steel open the Nether.", xp: 40, reward: [["minecraft:flint_and_steel", 1]] },
  { id: "island", chapter: "garden", parent: "leather", item: "sky_trees:meadow_island", title: "New neighbours", how: "Craft a meadow island, place it away from home and right-click it with an empty hand. There are six kinds.", xp: 40, paidBefore: true, reward: [["minecraft:lead", 2]] },
  { id: "terminal", chapter: "machines", parent: "iron", item: "toms_storage:ts.storage_terminal", title: "One screen for all chests", how: "Put an inventory connector next to your chests, then a storage terminal on it. Cables reach further.", goal: true, xp: 60, paidBefore: true, reward: [["toms_storage:ts.inventory_cable", 16]] },
  { id: "auto_hammer", chapter: "machines", parent: "sieve", item: "sky_trees:auto_hammer", title: "Hands off", how: "Craft an auto hammer. A hopper on top feeds it, and the result goes into the container below.", xp: 60, reward: [["minecraft:cobblestone", 64]] },
  { id: "auto_sieve", chapter: "machines", parent: "auto_hammer", item: "sky_trees:auto_sieve", title: "Rubble in, ore out", how: "Stack auto hammers and an auto sieve above a chest, and feed cobblestone at the top.", goal: true, xp: 60, paidBefore: true, reward: [["minecraft:hopper", 4]] },
  { id: "power", chapter: "machines", parent: "osmium", item: "mekanismgenerators:heat_generator", title: "First power", how: "Craft a heat generator.", goal: true, xp: 60, paidBefore: true, reward: [["minecraft:bone_block", 8]] },
  { id: "infuser", chapter: "machines", parent: "power", item: "mekanism:metallurgic_infuser", title: "Infusion", how: "Craft a metallurgic infuser for steel and alloys. It needs redstone.", xp: 60, reward: [["minecraft:redstone", 32]] },
  { id: "steel", chapter: "machines", parent: "infuser", item: "mekanism:ingot_steel", title: "Steel", how: "Infuse iron with carbon twice, then smelt the dust.", xp: 60, reward: [["minecraft:coal", 32]] },
  { id: "enrichment", chapter: "machines", parent: "steel", item: "mekanism:enrichment_chamber", title: "More from every leaf", how: "Craft an enrichment chamber to get more metal from raw ore.", goal: true, xp: 60, paidBefore: true, reward: [["minecraft:slime_ball", 4]] },
  { id: "certus", chapter: "network", parent: "power", item: "ae2:certus_quartz_crystal", title: "Certus without meteorites", how: "Ring a quartz sapling with quartz.", xp: 90, reward: [["minecraft:quartz", 16]] },
  { id: "cube", chapter: "network", parent: "certus", item: "ae2:mysterious_cube", title: "The missing meteorite", how: "Craft a mysterious cube, then break it for the inscriber presses.", xp: 90, reward: [["minecraft:experience_bottle", 8]] },
  { id: "inscriber", chapter: "network", parent: "cube", item: "ae2:inscriber", title: "Processors", how: "Craft an inscriber and press your first processor.", xp: 90, reward: [["minecraft:gold_ingot", 8]] },
  { id: "controller", chapter: "network", parent: "inscriber", item: "ae2:controller", title: "A network", how: "Craft an ME controller.", xp: 90, reward: [["minecraft:glowstone_dust", 32]] },
  { id: "drive", chapter: "network", parent: "controller", item: "ae2:drive", title: "One chest for everything", how: "Craft an ME drive and a storage cell.", xp: 90, reward: [["minecraft:diamond", 2]] },
  { id: "autocraft", chapter: "network", parent: "drive", item: "ae2:pattern_provider", title: "Autocrafting", how: "Craft a pattern provider, a molecular assembler and a crafting CPU.", goal: true, xp: 90, paidBefore: true, reward: [["minecraft:glowstone", 8]] },
  { id: "ender", chapter: "beyond", parent: "obsidian", item: "minecraft:ender_pearl", title: "Pearls on branches", how: "Ring a quartz sapling with obsidian.", xp: 120, reward: [["minecraft:arrow", 32]] },
  { id: "eye", chapter: "beyond", parent: "ender", item: "minecraft:ender_eye", title: "It blinks", how: "Ring a gold sapling with gunpowder for blaze rods, then craft an ender eye.", xp: 120, reward: [["minecraft:golden_apple", 2]] },
  { id: "end_gate", chapter: "beyond", parent: "eye", item: "sky_trees:end_gate", title: "A door in the void", how: "Craft an End Gate, then use one more ender eye on it. The portal can never be removed, so choose its place well.", xp: 120, reward: [["minecraft:ender_pearl", 8]] },
  { id: "end", chapter: "beyond", parent: "end_gate", item: "minecraft:end_stone", title: "The End", how: "Step through and bring back end stone. Pack blocks, a bow and food first.", goal: true, xp: 120, paidBefore: true, reward: [["minecraft:diamond", 8]] },
  { id: "earth_core", chapter: "heart", parent: "terminal", item: "sky_trees:earth_core", title: "Core of Earth", how: "Craft the first of three cores.", goal: true, xp: 300, reward: [["minecraft:experience_bottle", 16]] },
  { id: "machine_core", chapter: "heart", parent: "autocraft", item: "sky_trees:machine_core", title: "Core of Machines", how: "Craft the second core. Let the network do it.", goal: true, xp: 300, reward: [["minecraft:experience_bottle", 16]] },
  { id: "life_core", chapter: "heart", parent: "eye", item: "sky_trees:life_core", title: "Core of Life", how: "Craft the third core. It needs living soil and AE2's sky stone.", goal: true, xp: 300, reward: [["minecraft:experience_bottle", 16]] },
  { id: "heart", chapter: "heart", parent: "machine_core", item: "sky_trees:heart_of_the_sky", title: "Heart of the Sky", how: "Join the three cores with a nether star and dragon's breath. You have finished the pack.", goal: true, xp: 300, paidBefore: true, reward: [["minecraft:enchanted_golden_apple", 4], ["minecraft:firework_rocket", 64]] },
];
