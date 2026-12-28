/**
 * The resource trees, in progression order. This table drives the blocks, textures, recipes, loot
 * and the mod's Rust list.
 *
 * `drop` is what one leaf block gives. Its tier sets the `chance` per leaf, and how slowly a crouch grows the sapling.
 * `bulk` corrects the chance for a resource that recipes use in larger or smaller numbers. balance.ts prints the result.
 * A sapling is crafted from the `from` sapling ringed by eight `ring` items.
 */
export interface Tree {
  id: string;
  name: string;
  drop: string;
  tier: number;
  chance: number;
  from: string;
  ring: string;
  /** Colour of the specks on the leaves and the sapling, RRGGBB. */
  color: string;
}

/**
 * `patience`: one in this many crouches acts on the sapling.
 * `pot`: how many leaves' worth of drops a pot grows at a time. Less for the rare tiers, so that they stay rare.
 */
export const TIERS: Record<number, { name: string; chance: number; patience: number; pot: number }> = {
  1: { name: "Basic", chance: 0.35, patience: 2, pot: 24 },
  2: { name: "Common", chance: 0.2, patience: 3, pot: 24 },
  3: { name: "Useful", chance: 0.14, patience: 4, pot: 20 },
  4: { name: "Rare", chance: 0.09, patience: 5, pot: 16 },
  5: { name: "Precious", chance: 0.045, patience: 7, pot: 12 },
  6: { name: "Legendary", chance: 0.012, patience: 10, pot: 6 },
};

const LIST: (Omit<Tree, "chance"> & { bulk?: number })[] = [
  { id: "dirt", name: "Dirt", drop: "minecraft:dirt", tier: 1, from: "minecraft:oak_sapling", ring: "minecraft:dirt", color: "8a5a3a" },
  { id: "stone", name: "Stone", drop: "minecraft:cobblestone", tier: 1, from: "sky_trees:dirt_sapling", ring: "minecraft:dirt", color: "8c8c8c" },
  { id: "sand", name: "Sand", drop: "minecraft:sand", tier: 1, from: "sky_trees:dirt_sapling", ring: "minecraft:cobblestone", color: "e3d6a0" },
  { id: "clay", name: "Clay", drop: "minecraft:clay_ball", tier: 1, from: "sky_trees:dirt_sapling", ring: "minecraft:sand", color: "9fa8b8" },
  { id: "coal", name: "Coal", drop: "minecraft:coal", tier: 2, from: "sky_trees:stone_sapling", ring: "minecraft:charcoal", color: "2b2b2b" },
  { id: "iron", name: "Iron", drop: "minecraft:raw_iron", tier: 2, from: "sky_trees:stone_sapling", ring: "minecraft:cobblestone", color: "d8af93" },
  { id: "copper", name: "Copper", drop: "minecraft:raw_copper", tier: 2, from: "sky_trees:stone_sapling", ring: "minecraft:raw_iron", color: "d9734a" },
  { id: "redstone", name: "Redstone", drop: "minecraft:redstone", tier: 3, bulk: 1.5, from: "sky_trees:iron_sapling", ring: "minecraft:copper_ingot", color: "d01818" },
  { id: "osmium", name: "Osmium", drop: "mekanism:raw_osmium", tier: 3, from: "sky_trees:iron_sapling", ring: "minecraft:iron_ingot", color: "a9c6e8" },
  { id: "tin", name: "Tin", drop: "mekanism:raw_tin", tier: 3, from: "sky_trees:copper_sapling", ring: "minecraft:copper_ingot", color: "dfe3ea" },
  { id: "gold", name: "Gold", drop: "minecraft:raw_gold", tier: 4, from: "sky_trees:copper_sapling", ring: "mekanism:ingot_osmium", color: "f6cf3b" },
  { id: "lead", name: "Lead", drop: "mekanism:raw_lead", tier: 4, bulk: 1.2, from: "sky_trees:osmium_sapling", ring: "mekanism:ingot_tin", color: "565d78" },
  { id: "lapis", name: "Lapis", drop: "minecraft:lapis_lazuli", tier: 3, bulk: 1.5, from: "sky_trees:clay_sapling", ring: "minecraft:redstone", color: "2a52be" },
  { id: "quartz", name: "Quartz", drop: "minecraft:quartz", tier: 3, bulk: 1.3, from: "sky_trees:sand_sapling", ring: "minecraft:gold_ingot", color: "f2ebe2" },
  { id: "certus", name: "Certus Quartz", drop: "ae2:certus_quartz_crystal", tier: 3, from: "sky_trees:quartz_sapling", ring: "minecraft:quartz", color: "9fdcf0" },
  { id: "sky_stone", name: "Sky Stone", drop: "ae2:sky_stone_block", tier: 3, from: "sky_trees:certus_sapling", ring: "minecraft:obsidian", color: "3a3f46" },
  { id: "diamond", name: "Diamond", drop: "minecraft:diamond", tier: 5, bulk: 0.8, from: "sky_trees:gold_sapling", ring: "minecraft:lapis_block", color: "4aedd9" },
  { id: "fluorite", name: "Fluorite", drop: "mekanism:fluorite_gem", tier: 4, from: "sky_trees:lead_sapling", ring: "minecraft:lapis_lazuli", color: "7fe0b0" },
  { id: "uranium", name: "Uranium", drop: "mekanism:raw_uranium", tier: 4, from: "sky_trees:fluorite_sapling", ring: "mekanism:ingot_lead", color: "7fae4a" },
  // Mob drops and the way to the other dimensions. New trees go last: the position seeds the texture.
  { id: "leather", name: "Leather", drop: "minecraft:leather", tier: 3, from: "sky_trees:dirt_sapling", ring: "minecraft:wheat", color: "b0653a" },
  { id: "bone", name: "Bone", drop: "minecraft:bone", tier: 2, from: "sky_trees:stone_sapling", ring: "minecraft:bone_meal", color: "ece8d6" },
  { id: "slime", name: "Slime", drop: "minecraft:slime_ball", tier: 3, from: "sky_trees:clay_sapling", ring: "minecraft:sugar_cane", color: "7be05a" },
  { id: "gunpowder", name: "Gunpowder", drop: "minecraft:gunpowder", tier: 3, from: "sky_trees:coal_sapling", ring: "minecraft:flint", color: "6a6a6a" },
  { id: "obsidian", name: "Obsidian", drop: "minecraft:obsidian", tier: 4, bulk: 1.3, from: "sky_trees:coal_sapling", ring: "minecraft:lapis_lazuli", color: "3b2459" },
  { id: "ender", name: "Ender", drop: "minecraft:ender_pearl", tier: 5, from: "sky_trees:quartz_sapling", ring: "minecraft:obsidian", color: "128a76" },
  { id: "blaze", name: "Blaze", drop: "minecraft:blaze_rod", tier: 5, from: "sky_trees:gold_sapling", ring: "minecraft:gunpowder", color: "ffab1f" },
  { id: "string", name: "String", drop: "minecraft:string", tier: 2, from: "sky_trees:leather_sapling", ring: "minecraft:string", color: "e8e8e8" },
  { id: "feather", name: "Feather", drop: "minecraft:feather", tier: 2, from: "sky_trees:leather_sapling", ring: "minecraft:wheat_seeds", color: "f4f4ff" },
  { id: "glowstone", name: "Glowstone", drop: "minecraft:glowstone_dust", tier: 3, bulk: 1.5, from: "sky_trees:redstone_sapling", ring: "minecraft:gold_ingot", color: "ffd36b" },
  { id: "amethyst", name: "Amethyst", drop: "minecraft:amethyst_shard", tier: 3, from: "sky_trees:quartz_sapling", ring: "minecraft:lapis_lazuli", color: "a678f1" },
  { id: "prismarine", name: "Prismarine", drop: "minecraft:prismarine_shard", tier: 3, bulk: 1.2, from: "sky_trees:clay_sapling", ring: "minecraft:lapis_lazuli", color: "5fa898" },
  { id: "emerald", name: "Emerald", drop: "minecraft:emerald", tier: 5, from: "sky_trees:diamond_sapling", ring: "minecraft:gold_ingot", color: "17dd62" },
  { id: "netherite", name: "Netherite", drop: "minecraft:netherite_scrap", tier: 6, from: "sky_trees:diamond_sapling", ring: "minecraft:diamond", color: "5a4a44" },
  { id: "experience", name: "Experience", drop: "minecraft:experience_bottle", tier: 5, bulk: 1.2, from: "sky_trees:emerald_sapling", ring: "minecraft:lapis_block", color: "b8ff3c" },
  { id: "wool", name: "Wool", drop: "minecraft:white_wool", tier: 2, from: "sky_trees:string_sapling", ring: "minecraft:string", color: "f2f2f2" },
  { id: "ink", name: "Ink", drop: "minecraft:ink_sac", tier: 2, from: "sky_trees:clay_sapling", ring: "minecraft:coal", color: "2e2f4d" },
  { id: "ice", name: "Ice", drop: "minecraft:ice", tier: 2, from: "sky_trees:clay_sapling", ring: "minecraft:glass", color: "a5c8ff" },
  { id: "honey", name: "Honey", drop: "minecraft:honeycomb", tier: 3, from: "sky_trees:string_sapling", ring: "minecraft:sugar", color: "f0a020" },
  { id: "bio_fuel", name: "Bio Fuel", drop: "mekanism:bio_fuel", tier: 2, from: "sky_trees:slime_sapling", ring: "minecraft:hay_block", color: "6f8f2a" },
  { id: "sulfur", name: "Sulfur", drop: "mekanism:dust_sulfur", tier: 3, from: "sky_trees:gunpowder_sapling", ring: "minecraft:gunpowder", color: "d9d04a" },
  { id: "silicon", name: "Silicon", drop: "ae2:silicon", tier: 3, from: "sky_trees:certus_sapling", ring: "ae2:silicon", color: "7a7f8c" },
  { id: "fluix", name: "Fluix", drop: "ae2:fluix_crystal", tier: 4, from: "sky_trees:certus_sapling", ring: "ae2:fluix_crystal", color: "8a4fd0" },
  { id: "uraninite", name: "Uraninite", drop: "powah:uraninite_raw", tier: 4, from: "sky_trees:lead_sapling", ring: "powah:dielectric_paste", color: "3fae3f" },
  { id: "phantom", name: "Phantom", drop: "minecraft:phantom_membrane", tier: 4, from: "sky_trees:feather_sapling", ring: "minecraft:leather", color: "c9c6a8" },
  { id: "echo", name: "Echo", drop: "minecraft:echo_shard", tier: 5, from: "sky_trees:amethyst_sapling", ring: "minecraft:amethyst_block", color: "0f4a55" },
  { id: "sponge", name: "Sponge", drop: "minecraft:sponge", tier: 5, from: "sky_trees:prismarine_sapling", ring: "minecraft:honeycomb", color: "d6cf4c" },
  { id: "soul", name: "Soul", drop: "minecraft:soul_sand", tier: 2, from: "sky_trees:sand_sapling", ring: "minecraft:netherrack", color: "5b4538" },
  { id: "magma", name: "Magma", drop: "minecraft:magma_cream", tier: 4, from: "sky_trees:blaze_sapling", ring: "minecraft:slime_ball", color: "e08a2c" },
  { id: "ghast", name: "Ghast", drop: "minecraft:ghast_tear", tier: 5, from: "sky_trees:blaze_sapling", ring: "minecraft:magma_cream", color: "dfeaea" },
  { id: "skull", name: "Skull", drop: "minecraft:wither_skeleton_skull", tier: 6, from: "sky_trees:soul_sapling", ring: "minecraft:coal_block", color: "3a3a3a" },
  { id: "breeze", name: "Breeze", drop: "minecraft:breeze_rod", tier: 5, from: "sky_trees:blaze_sapling", ring: "minecraft:packed_ice", color: "9fb4e8" },
  { id: "end_stone", name: "End Stone", drop: "minecraft:end_stone", tier: 1, from: "sky_trees:stone_sapling", ring: "minecraft:end_stone", color: "e4e3a6" },
  { id: "chorus", name: "Chorus", drop: "minecraft:chorus_fruit", tier: 3, from: "sky_trees:end_stone_sapling", ring: "minecraft:end_stone", color: "9a6b9a" },
  { id: "shulker", name: "Shulker", drop: "minecraft:shulker_shell", tier: 5, from: "sky_trees:chorus_sapling", ring: "minecraft:popped_chorus_fruit", color: "a878a8" },
  { id: "star", name: "Star", drop: "minecraft:nether_star", tier: 6, bulk: 0.8, from: "sky_trees:skull_sapling", ring: "minecraft:netherite_scrap", color: "fffbd0" },
];
export const TREES: Tree[] = LIST.map((t) => ({ ...t, chance: Number((TIERS[t.tier].chance * (t.bulk ?? 1)).toFixed(4)) }));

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
  /** How the thing works, for the Quest Map: one line per fact. */
  learn?: string[];
  goal?: boolean;
  /** Not on the way to the last block: it becomes the goal by itself only when nothing else is open. */
  side?: true;
  /** Every step counts, not only the last one. */
  all?: true;
  /** Claimed once in the Quest Book. */
  xp: number;
  reward: [item: string, count: number][];
  /** The player takes only one of the rewards. */
  choose?: true;
  /** The pack paid this one on completion before the book existed. */
  paidBefore?: true;
}

/** In the order of the book. The first open quest in QUESTS is the goal, unless the player picks another. */
export const CHAPTERS: { id: string; title: string; item: string; side?: true }[] = [
  { id: "start", title: "First steps", item: "sky_trees:crook" },
  { id: "garden", title: "The garden", item: "minecraft:oak_sapling" },
  { id: "storage", title: "Storage", item: "sophisticatedstorage:barrel" },
  { id: "kitchen", title: "The kitchen", item: "farmersdelight:cooking_pot", side: true },
  { id: "building", title: "Building", item: "constructionstick:iron_stick", side: true },
  { id: "machines", title: "Machines", item: "mekanism:enrichment_chamber" },
  { id: "network", title: "The network", item: "ae2:controller" },
  { id: "power", title: "Big power", item: "powah:energizing_orb", side: true },
  { id: "orchard", title: "The orchard", item: "minecraft:amethyst_shard", side: true },
  { id: "lab", title: "The monster lab", item: "hostilenetworks:sim_chamber", side: true },
  { id: "beyond", title: "Beyond the void", item: "minecraft:ender_eye" },
  { id: "heart", title: "Heart of the Sky", item: "minecraft:nether_star" },
  { id: "crown", title: "Crown of the Sky", item: "sky_trees:sky_crown" },
  { id: "challenges", title: "Challenges", item: "minecraft:beacon", side: true },
];

export const QUESTS: Quest[] = [
  { id: "crook", chapter: "start", parent: "root", item: "sky_trees:crook", title: "By hook or by crook", how: "It gives more from every leaf, and string. Hold C to clear up to 64 leaves at once.", xp: 20, paidBefore: true, reward: [["minecraft:bone_meal", 16]] },
  { id: "dirt", chapter: "start", parent: "crook", item: "minecraft:dirt", title: "More ground", how: "Leaves drop resources here. Your first tree gives dirt.", xp: 20, reward: [["minecraft:bone_meal", 8]] },
  { id: "stone", chapter: "start", parent: "dirt", item: "minecraft:cobblestone", title: "Stone from leaves", how: "Every new sapling is an old one with eight things around it.", learn: ["Point at any item and press R to see how to make it, or U to see what it is good for.", "Ctrl+F or Cmd+F starts a new search in the item list on the right. Search a metal to see which tree drops it."], xp: 20, reward: [["minecraft:bread", 8]] },
  { id: "furnace", chapter: "start", parent: "stone", item: "minecraft:furnace", title: "Heat", how: "It smelts ore, sand and food.", xp: 20, reward: [["minecraft:charcoal", 8]] },
  { id: "hammer", chapter: "start", parent: "stone", item: "sky_trees:stone_hammer", title: "Hammer time", how: "It crushes cobblestone to gravel, sand and dust.", xp: 20, paidBefore: true, reward: [["minecraft:lava_bucket", 1]] },
  { id: "sieve", chapter: "start", parent: "hammer", item: "sky_trees:sieve", title: "Sift the rubble", how: "It finds seeds, ores and gems in dirt, gravel, sand and dust.", xp: 20, reward: [["minecraft:gravel", 32]] },
  { id: "bread", chapter: "start", parent: "sieve", item: "minecraft:bread", title: "Daily bread", how: "Hold right-click with bone meal on a crop: it grows and gets harvested.", xp: 20, reward: [["minecraft:bone_meal", 32]] },
  { id: "leather", chapter: "start", parent: "bread", item: "minecraft:leather", title: "No cows harmed", how: "Leather grows on trees too.", xp: 40, reward: [["minecraft:golden_carrot", 8]] },
  { id: "sleep", chapter: "start", parent: "leather", item: "minecraft:white_bed", title: "A place to rest", how: "Sleep skips the night, and you wake up here if you die.", learn: ["You keep your items when you die, also in the void."], xp: 40, reward: [["minecraft:torch", 16]] },
  { id: "iron", chapter: "start", parent: "stone", item: "minecraft:raw_iron", title: "Metal fruit", how: "The next tree gives your first metal.", xp: 20, reward: [["minecraft:torch", 16]] },
  { id: "backpack", chapter: "start", parent: "crook", item: "sophisticatedbackpacks:backpack", title: "Room to carry", how: "Press J to open your backpack. Click a stack in your inventory to store it. Click a stored stack to take it out.", learn: ["With Trinkets, press N and click your backpack to wear it. J opens it from the Back slot.", "Right-click a stack in your inventory to store one item. Right-click a stored stack to take half.", "Backpacks cannot hold other backpacks or shulker boxes.", "To craft inside, install a Crafting Upgrade. See A bigger bag in Storage."], xp: 20, reward: [["minecraft:cooked_beef", 8]] },
  { id: "copper", chapter: "garden", parent: "iron", item: "minecraft:raw_copper", title: "Copper canopy", how: "You need it for redstone and the first machines.", xp: 40, reward: [["minecraft:redstone", 16]] },
  { id: "silk", chapter: "garden", parent: "leather", item: "minecraft:string", title: "Silk without spiders", how: "Enough string for backpacks, wool and bows.", xp: 40, reward: [["minecraft:white_wool", 8]] },
  { id: "wool", chapter: "garden", parent: "silk", item: "minecraft:white_wool", title: "Sheep not needed", how: "Beds, elevators and colours need a lot of wool.", side: true, xp: 40, reward: [["minecraft:shears", 1]] },
  { id: "feather", chapter: "garden", parent: "leather", item: "minecraft:feather", title: "Birds of a branch", how: "Feathers make arrows.", xp: 40, reward: [["minecraft:arrow", 16]] },
  { id: "iron_crook", chapter: "garden", parent: "iron", item: "sky_trees:iron_crook", title: "A better crook", how: "It cuts leaves twice as fast and lasts longer.", xp: 40, reward: [["minecraft:bone_meal", 32]] },
  { id: "pot", chapter: "garden", parent: "hammer", item: "sky_trees:tree_pot", title: "Trees in pots", how: "A pot grows a tree in one block, about once a minute.", learn: ["Right-click it with dirt, then with a sapling. A better sapling or soil replaces the old one, and you get that back.", "A right-click takes the drops. Right-click the empty pot to open its screen.", "Put a hopper in as well, and the pot fills the chest below it by itself."], xp: 40, reward: [["minecraft:clay_ball", 16]] },
  { id: "pot_rank", chapter: "garden", parent: "pot", item: "sky_trees:tree_pot", title: "Room for more", how: "An upgraded pot grows two trees at once, then three and four.", side: true, learn: ["The next upgrades cost gold and diamonds. The trees can be the same or different ones.", "A pot also learns. Each harvest counts, and at level 10 it adds 2 to the speed of its soil.", "A broken pot keeps its level and its upgrades."], xp: 40, reward: [["minecraft:gold_ingot", 4]] },
  { id: "compost", chapter: "garden", parent: "pot", item: "sky_trees:compost", title: "Fallen leaves", how: "It feeds a pot, and the trees in it grow faster.", side: true, learn: ["Right-click a pot with it, or put it in on the screen. One lasts for 16 harvests, and Bone Meal for 8.", "A hopper on top of the pot puts it in by itself."], xp: 40, reward: [["minecraft:bone_meal", 16]] },
  { id: "crucible", chapter: "garden", parent: "pot", item: "sky_trees:crucible", title: "Stone soup", how: "It melts cobblestone to lava, for machines, power and the backpack's furnace.", side: true, learn: ["It needs something hot below it. A torch is slow, then come a campfire, fire or a Magma Block, and lava is four times as fast.", "Right-click it with cobblestone, then with an empty bucket. An empty hand shows what is in it.", "A hopper puts cobblestone in, and pipes take the lava out."], xp: 40, reward: [["minecraft:magma_block", 1], ["minecraft:bucket", 1]] },
  { id: "island", chapter: "garden", parent: "leather", item: "sky_trees:meadow_island", title: "New neighbours", how: "It becomes a 9x9 island with animals. There are six kinds.", learn: ["With Chunk Map, press Y to mark your island. Press M to see the map."], xp: 40, paidBefore: true, choose: true, reward: [["minecraft:lead", 2], ["minecraft:egg", 8], ["minecraft:hay_block", 8]] },
  { id: "breed", chapter: "garden", parent: "island", item: "minecraft:wheat", title: "Baby steps", how: "Two animals and some food make a third one.", side: true, learn: ["Cows and sheep want wheat, pigs carrots, chickens seeds.", "Right-click two adults of the same kind, one after the other."], xp: 40, reward: [["minecraft:egg", 8]] },
  { id: "travel", chapter: "garden", parent: "island", item: "minecraft:lodestone", title: "Fast travel", how: "Lodestones link your islands. Stand on one to travel to another.", xp: 40, reward: [["minecraft:bread", 16]] },
  { id: "soil", chapter: "garden", parent: "island", item: "sky_trees:rich_soil", title: "Good dirt", how: "Use it on a pot. The tree grows twice as fast.", xp: 40, reward: [["minecraft:bone_block", 4]] },
  { id: "paper", chapter: "garden", parent: "soil", item: "minecraft:book", title: "Paper trail", how: "Sugar cane grows when you crouch beside it or use bone meal on it.", xp: 40, reward: [["minecraft:lapis_lazuli", 8]] },
  { id: "osmium", chapter: "garden", parent: "iron", item: "mekanism:raw_osmium", title: "Osmium orchard", how: "Mekanism's metal, for every machine.", xp: 40, reward: [["minecraft:iron_ingot", 8]] },
  { id: "obsidian", chapter: "garden", parent: "iron", item: "minecraft:obsidian", title: "Black bark", how: "Three trees lead to it. Ten obsidian and a flint and steel open the Nether.", xp: 40, reward: [["minecraft:flint_and_steel", 1]] },
  { id: "bigger_chest", chapter: "storage", parent: "copper", item: "sophisticatedstorage:chest", title: "Bigger chests", how: "Chests and barrels that grow with you.", learn: ["Use a tier upgrade on the placed chest to make it bigger. The items inside stay.", "The next upgrades are iron, gold and diamond.", "Middle-click in any chest, backpack or your inventory to sort it."], xp: 50, reward: [["minecraft:copper_ingot", 16]] },
  { id: "terminal", chapter: "storage", parent: "iron", item: "toms_storage:ts.storage_terminal", title: "One screen for all chests", how: "See and take everything in your chests from one screen.", goal: true, learn: ["Place your chests side by side and put the Inventory Connector against one of them. It joins every chest that touches it or a joined chest, up to 16 blocks away.", "Put the Storage Terminal on the connector. It then shows all joined chests. On a single chest it shows only that one.", "In the terminal, type to search. Click takes a stack, right-click takes half. Click a stack in your inventory to store it.", "A hopper that points into the connector stores items for you."], xp: 60, paidBefore: true, choose: true, reward: [["toms_storage:ts.inventory_cable", 16], ["minecraft:chest", 16], ["minecraft:copper_ingot", 32]] },
  { id: "cables", chapter: "storage", parent: "terminal", item: "toms_storage:ts.inventory_cable", title: "Cables to every chest", how: "Reach chests that stand far away.", learn: ["Start the cable at the Inventory Connector.", "At each far chest, put a Cable Connector against the chest and lead the cable to it.", "A terminal does not work on a plain cable. Put it on a Cable Connector or on the Inventory Connector.", "A network needs one Inventory Connector."], xp: 60, reward: [["minecraft:chest", 8]] },
  { id: "crafting_terminal", chapter: "storage", parent: "terminal", item: "toms_storage:ts.crafting_terminal", title: "Craft from every chest", how: "It crafts with all items in your chests.", learn: ["Place it against the connector or a chest. If it looks empty, check which face it touches.", "Right-click a stored item to pick it, then click an empty grid cell to place one.", "The grid refills itself from your chests while they last."], xp: 60, reward: [["minecraft:chest", 8]] },
  { id: "pickup", chapter: "storage", parent: "backpack", item: "sophisticatedbackpacks:pickup_upgrade", title: "Hands free", how: "Your backpack picks up what you break.", learn: ["Open the backpack and shift-click the upgrade in your inventory to put it in.", "Later, the Magnet Upgrade pulls items in from further away."], xp: 60, reward: [["minecraft:slime_ball", 8]] },
  { id: "stack_upgrade", chapter: "storage", parent: "pickup", item: "sophisticatedbackpacks:stack_upgrade_starter_tier", title: "Deep pockets", how: "Each slot of your backpack holds more than one stack.", side: true, learn: ["Open the backpack and shift-click the upgrade in your inventory to put it in."], xp: 60, reward: [["minecraft:copper_ingot", 16]] },
  { id: "iron_backpack", chapter: "storage", parent: "pickup", item: "sophisticatedbackpacks:iron_backpack", title: "A bigger bag", how: "More rows, and more room for upgrades.", side: true, learn: ["Take off your backpack with N first.", "Surround a basic backpack with eight iron ingots. For copper, put four iron ingots above, below and beside it.", "Surround iron with gold ingots, then gold with diamonds. Use a smithing table for netherite. Contents and upgrades stay."], xp: 60, reward: [["minecraft:golden_carrot", 8]] },
  { id: "bag_crafting", chapter: "storage", parent: "pickup", item: "sophisticatedbackpacks:crafting_upgrade", title: "Workshop to go", how: "A crafting grid in your backpack that refills itself.", side: true, learn: ["Open the backpack with J and shift-click the upgrade in your inventory. Then click the crafting table on the left.", "In JEI, + puts a recipe into the grid. The items come from the backpack and your inventory.", "Shift-click the result to craft as many as you can."], xp: 60, reward: [["minecraft:iron_ingot", 16]] },
  { id: "bag_furnace", chapter: "storage", parent: "pickup", item: "sky_trees:iron_furnace_upgrade", title: "Furnace to go", how: "Your backpack smelts raw ores and food while you walk.", side: true, learn: ["Put it into an upgrade slot of the backpack, and coal or charcoal into the backpack.", "Right-click the upgrade to switch on more fuels: leaves, wood and lava. The weakest burns first.", "On that page, Shift-click an item to put it in the queue. Click a queued item to cook it next.", "The page also shows the next furnace. Click it to upgrade on the spot.", "Gold, diamond and netherite make it faster, and need less fuel. The best one is 16 times as fast and needs a fifth of the fuel."], xp: 60, reward: [["minecraft:coal", 32]] },
  { id: "knife", chapter: "kitchen", parent: "sieve", item: "farmersdelight:flint_knife", title: "Sharp ideas", how: "The first tool of a cook. It gets straw from ripe wheat and grass.", xp: 30, reward: [["minecraft:apple", 4]] },
  { id: "straw", chapter: "kitchen", parent: "knife", item: "farmersdelight:canvas", title: "Last straw", how: "Straw makes rope and canvas.", learn: ["Break ripe wheat with the knife in your hand to get straw."], xp: 30, reward: [["farmersdelight:rope", 8]] },
  { id: "crops", chapter: "kitchen", parent: "knife", item: "farmersdelight:onion", title: "Strange seeds", how: "New vegetables hide in plain dirt.", all: true, learn: ["Sieve Dirt for all four.", "Cabbage and onion grow on farmland like wheat.", "Rice grows in shallow water, one block deep, on dirt.", "Tomatoes grow on farmland. With rope above them they climb."], xp: 40, reward: [["minecraft:bone_meal", 16]] },
  { id: "board", chapter: "kitchen", parent: "knife", item: "farmersdelight:cutting_board", title: "Chop chop", how: "It cuts meat and vegetables into more pieces.", learn: ["Right-click the board with food, then right-click it with the knife."], xp: 30, reward: [["minecraft:beef", 4]] },
  { id: "stove", chapter: "kitchen", parent: "board", item: "farmersdelight:stove", title: "The heart of the kitchen", how: "It fries food on top and heats a pot.", xp: 40, reward: [["minecraft:coal", 16]] },
  { id: "cooking_pot", chapter: "kitchen", parent: "stove", item: "farmersdelight:cooking_pot", title: "Something is cooking", how: "It turns simple crops into real meals.", learn: ["Put the pot on a stove that burns, or on a campfire.", "Right-click it, put in the ingredients, and bowls into the slot on the right.", "A hopper on top fills it."], xp: 40, reward: [["minecraft:bowl", 16]] },
  { id: "rice", chapter: "kitchen", parent: "cooking_pot", item: "farmersdelight:cooked_rice", title: "Warm meals", how: "Meals from the pot keep you full for a long time.", xp: 40, reward: [["farmersdelight:tomato_sauce", 4]] },
  { id: "soup", chapter: "kitchen", parent: "cooking_pot", item: "farmersdelight:vegetable_soup", title: "Five a day", how: "Nothing in it but your own garden.", xp: 40, reward: [["minecraft:golden_carrot", 8]] },
  { id: "burger", chapter: "kitchen", parent: "soup", item: "farmersdelight:hamburger", title: "Worth the work", how: "Bread, meat, cabbage, tomato and onion.", xp: 60, reward: [["farmersdelight:hamburger", 4]] },
  { id: "feast", chapter: "kitchen", parent: "burger", item: "farmersdelight:shepherds_pie_block", title: "Dinner for four", how: "A whole dish that you place on a table.", learn: ["Place the pie and right-click it with a bowl to take a portion."], xp: 90, choose: true, reward: [["minecraft:golden_apple", 2], ["minecraft:golden_carrot", 32], ["minecraft:cake", 4]] },
  { id: "stick", chapter: "building", parent: "iron", item: "constructionstick:iron_stick", title: "Build it wide", how: "It places a whole row of blocks at once.", learn: ["Look at the side of a block and right-click. The stick continues that side with the same block from your inventory.", "The iron stick places up to 27 blocks, the diamond stick up to 128."], xp: 40, reward: [["minecraft:oak_planks", 64]] },
  { id: "carry", chapter: "building", parent: "bigger_chest", item: "minecraft:barrel", title: "Heavy lifting", how: "You can carry a full chest.", learn: ["Sneak and right-click a chest or a machine with both hands empty. You hold it with everything inside.", "Right-click the ground to put it down.", "It also works with animals."], xp: 40, reward: [["minecraft:chest", 8]] },
  { id: "mega_torch", chapter: "building", parent: "stick", item: "sky_trees:mega_torch", title: "No more visitors", how: "No monsters appear near it.", learn: ["Run /darkspots to mark unlit places on your floor. The torch protects 64 blocks in every direction.", "Put it in the middle of your base. Build a dark platform further away if you want monsters."], xp: 60, reward: [["minecraft:torch", 64]] },
  { id: "islands", chapter: "building", parent: "island", item: "sky_trees:cherry_island", title: "Around the world", how: "One island of every kind.", all: true, learn: ["Each island has its own biome, plants and animals.", "Keep at least 9 blocks of free space between two of them."], xp: 120, choose: true, reward: [["minecraft:name_tag", 4], ["minecraft:saddle", 2], ["minecraft:bee_spawn_egg", 2]] },
  { id: "diamond_stick", chapter: "building", parent: "stick", item: "constructionstick:diamond_stick", title: "Master builder", how: "Up to 128 blocks with one click.", xp: 90, reward: [["minecraft:quartz_block", 32]] },
  { id: "elevator", chapter: "building", parent: "wool", item: "elevatorid:elevator_white", title: "Going up", how: "Floors without stairs.", learn: ["Place two of the same colour above each other.", "Stand on one: jump to go up, sneak to go down."], xp: 90, reward: [["elevatorid:elevator_white", 2]] },
  { id: "factory_style", chapter: "building", parent: "stick", item: "factory_blocks:factory", title: "Industrial base", how: "Optional: 49 factory panels, grates, vents and hazard stripes.", side: true, xp: 40, reward: [["factory_blocks:factory", 16]] },
  { id: "xtone_style", chapter: "building", parent: "stick", item: "xtonesreworked:xtone_tile", title: "Sci-fi panels", how: "Optional: 34 modern tone families of 16 decorative blocks.", side: true, xp: 40, reward: [["xtonesreworked:xtone_tile", 16]] },
  { id: "simply_light", chapter: "building", parent: "mega_torch", item: "simplylight:illuminant_block", title: "Clean lighting", how: "Optional: modern light-emitting blocks and panels in every colour.", side: true, xp: 40, reward: [["simplylight:illuminant_block", 8]] },
  { id: "extra_lights", chapter: "building", parent: "mega_torch", item: "additional_lights:al_lamp_iron_block", title: "Accent lamps", how: "Optional: decorative lamps, floor torches and wall torches.", side: true, xp: 40, reward: [["additional_lights:al_lamp_iron_block", 4]] },
  { id: "auto_hammer", chapter: "machines", parent: "sieve", item: "sky_trees:auto_hammer", title: "Hands off", how: "A hopper on top feeds it, and the result goes into the container below.", learn: ["A hopper or pipe feeds it from above. The result goes into the block below. It needs no power.", "Stack three: cobblestone becomes gravel, then sand, then dust."], xp: 60, reward: [["minecraft:cobblestone", 64]] },
  { id: "auto_sieve", chapter: "machines", parent: "auto_hammer", item: "sky_trees:auto_sieve", title: "Rubble in, ore out", how: "Stack auto hammers and an auto sieve above a chest, and feed cobblestone at the top.", goal: true, xp: 60, paidBefore: true, choose: true, reward: [["minecraft:hopper", 4], ["minecraft:redstone", 32], ["minecraft:bone_meal", 64]] },
  { id: "power", chapter: "machines", parent: "osmium", item: "mekanismgenerators:heat_generator", title: "First power", how: "Machines need power, and this makes your first.", goal: true, learn: ["The Heat Generator burns fuel, and lava beside it heats it too.", "It gives power only through its front. Put the machine or the cable there."], xp: 60, paidBefore: true, reward: [["minecraft:bone_block", 8]] },
  { id: "infuser", chapter: "machines", parent: "power", item: "mekanism:metallurgic_infuser", title: "Infusion", how: "It makes steel, alloys and circuits.", xp: 60, reward: [["minecraft:redstone", 32]] },
  { id: "steel", chapter: "machines", parent: "infuser", item: "mekanism:ingot_steel", title: "Steel", how: "Two rounds in the infuser, then the furnace.", xp: 60, reward: [["minecraft:coal", 32]] },
  { id: "cable", chapter: "machines", parent: "steel", item: "mekanism:basic_universal_cable", title: "Longer reach", how: "Cables carry power, so machines can stand anywhere.", xp: 60, reward: [["minecraft:redstone", 16]] },
  { id: "enrichment", chapter: "machines", parent: "steel", item: "mekanism:enrichment_chamber", title: "More from every leaf", how: "Three raw metal give four dust. Smelt the dust.", goal: true, xp: 60, paidBefore: true, choose: true, reward: [["minecraft:slime_ball", 8], ["minecraft:iron_ingot", 32], ["mekanism:alloy_infused", 8]] },
  { id: "crusher", chapter: "machines", parent: "enrichment", item: "mekanism:crusher", title: "Ground down", how: "It crushes cobblestone, and ingots to dust.", xp: 60, reward: [["minecraft:iron_ingot", 16]] },
  { id: "smelter", chapter: "machines", parent: "enrichment", item: "mekanism:energized_smelter", title: "Furnace without coal", how: "It smelts with power.", side: true, xp: 60, reward: [["minecraft:glass", 32]] },
  { id: "factory", chapter: "machines", parent: "smelter", item: "mekanism:basic_smelting_factory", title: "Three at once", how: "A factory works on several stacks at the same time.", side: true, learn: ["Every machine has a factory. The next tiers do five, seven and nine at once."], xp: 90, reward: [["mekanism:alloy_infused", 8]] },
  { id: "bio", chapter: "machines", parent: "enrichment", item: "mekanismgenerators:bio_generator", title: "Green power", how: "It burns bio fuel, and that grows on trees.", side: true, learn: ["Put bio fuel trees into pots, and lead a hopper from the pot into the generator."], xp: 90, reward: [["mekanism:bio_fuel", 32]] },
  { id: "battery", chapter: "machines", parent: "enrichment", item: "mekanism:basic_energy_cube", title: "Saved for later", how: "It stores power for busy moments.", xp: 60, reward: [["minecraft:redstone", 32]] },
  { id: "purify", chapter: "machines", parent: "battery", item: "mekanism:purification_chamber", title: "Twice the metal", how: "One raw metal gives two ingots.", side: true, learn: ["The Electrolytic Separator splits water into hydrogen and oxygen. Pressurized Tubes lead the oxygen to the chamber.", "Clumps go into the Crusher, then into the Enrichment Chamber, then into a furnace."], xp: 120, reward: [["minecraft:raw_gold", 32]] },
  { id: "wind", chapter: "machines", parent: "battery", item: "mekanismgenerators:wind_generator", title: "Power from the wind", how: "A little power day and night, without fuel.", side: true, learn: ["It is five blocks high and needs open sky above it.", "It makes 1 FE a tick near the ground and up to 5 at the top of the world. A Heat Generator makes 7 for each side that touches lava."], xp: 90, reward: [["mekanism:alloy_infused", 8]] },
  { id: "sunlight", chapter: "machines", parent: "wind", item: "mekanismgenerators:solar_generator", title: "Power from the sun", how: "Small and quiet, but only by day.", side: true, learn: ["It must see the sky.", "Four of them make the Advanced Solar Generator."], xp: 90, reward: [["minecraft:glass", 32]] },
  { id: "gas_power", chapter: "machines", parent: "wind", item: "mekanismgenerators:gas_burning_generator", title: "Gas power", how: "It burns hydrogen, or ethene for four times the power.", side: true, learn: ["The Electrolytic Separator makes hydrogen from water.", "The Pressurized Reaction Chamber makes ethene from bio fuel, water and hydrogen."], xp: 120, reward: [["mekanism:bio_fuel", 64]] },
  { id: "jetpack", chapter: "machines", parent: "battery", item: "mekanism:jetpack", title: "Up, up and away", how: "Falling off the island is over.", side: true, learn: ["It flies with hydrogen. The Electrolytic Separator makes hydrogen from water and power.", "Put the jetpack into the slot of a Chemical Tank with hydrogen to fill it."], xp: 120, reward: [["minecraft:feather", 32]] },
  { id: "atomic", chapter: "machines", parent: "battery", item: "mekanism:alloy_atomic", title: "Alloys of the future", how: "The best machines and tools need them.", side: true, xp: 120, reward: [["mekanism:alloy_reinforced", 8]] },
  { id: "disassembler", chapter: "machines", parent: "atomic", item: "mekanism:atomic_disassembler", title: "One tool for all", how: "Pickaxe, axe, shovel and sword in one. It runs on power.", side: true, xp: 150, choose: true, reward: [["minecraft:experience_bottle", 16], ["mekanism:alloy_atomic", 2], ["minecraft:diamond", 8]] },
  { id: "certus", chapter: "network", parent: "power", item: "ae2:certus_quartz_crystal", title: "Certus without meteorites", how: "AE2 runs on this crystal. The way leads over gold and quartz.", xp: 90, reward: [["minecraft:quartz", 16]] },
  { id: "cube", chapter: "network", parent: "certus", item: "ae2:mysterious_cube", title: "The missing meteorite", how: "It holds the four presses that make processors.", learn: ["AE2 calls the plates presses. The four presses make the parts of processors. They are never used up, so one set is enough."], xp: 90, reward: [["minecraft:experience_bottle", 8]] },
  { id: "inscriber", chapter: "network", parent: "cube", item: "ae2:inscriber", title: "Processors", how: "Processors are the brain of every AE2 block.", learn: ["The press goes into the top slot, the material into the middle.", "Each processor needs two prints: its own circuit, and silicon. Then press both together with redstone in the middle."], xp: 90, reward: [["minecraft:gold_ingot", 8]] },
  { id: "controller", chapter: "network", parent: "inscriber", item: "ae2:controller", title: "A network", how: "The heart of a storage network.", learn: ["Everything that touches, by cable or side by side, is one network.", "It needs power: put an Energy Acceptor against the controller and lead power to it.", "All controller blocks of a network must touch each other."], xp: 90, reward: [["minecraft:glowstone_dust", 32]] },
  { id: "drive", chapter: "network", parent: "controller", item: "ae2:drive", title: "One chest for everything", how: "All items in one place, with one screen to search them.", learn: ["The drive only holds cells. The cells hold the items, so put at least one in.", "The terminal is a flat part. Right-click the side of a cable with it.", "Shift-click items in the terminal to store them. Click a stored stack to take it."], xp: 90, choose: true, reward: [["minecraft:diamond", 2], ["ae2:certus_quartz_crystal", 32], ["minecraft:redstone", 64]] },
  { id: "cell_4k", chapter: "network", parent: "drive", item: "ae2:item_storage_cell_4k", title: "More space", how: "Four times the room of the first cell.", xp: 90, reward: [["minecraft:quartz", 32]] },
  { id: "channels", chapter: "network", parent: "drive", item: "ae2:fluix_smart_dense_cable", title: "Room for more devices", how: "Thick cables carry more of the network.", side: true, learn: ["Each device, such as a drive, a terminal or a bus, uses one channel.", "Without a controller a network runs 8 devices.", "With a controller, a normal cable carries 8 channels and a dense cable 32. The smart ones show how many are in use.", "Too many devices on one cable: some stay dark. Start another cable at another side of the controller."], xp: 90, reward: [["ae2:fluix_glass_cable", 16]] },
  { id: "buses", chapter: "network", parent: "drive", item: "ae2:storage_bus", title: "In and out", how: "The network fetches and delivers by itself.", all: true, side: true, learn: ["An Import Bus pulls items from the chest or machine it touches.", "An Export Bus gives the items you choose to it.", "A Storage Bus makes a whole chest part of the network."], xp: 90, reward: [["minecraft:hopper", 4]] },
  { id: "fluix", chapter: "network", parent: "controller", item: "ae2:fluix_crystal", title: "Purple harvest", how: "No more throwing crystals into water.", side: true, xp: 90, reward: [["ae2:fluix_crystal", 8]] },
  { id: "silicon", chapter: "network", parent: "inscriber", item: "ae2:silicon", title: "Chips from a tree", how: "Every processor needs silicon.", side: true, xp: 90, reward: [["ae2:silicon", 16]] },
  { id: "autocraft", chapter: "network", parent: "drive", item: "ae2:pattern_provider", title: "Autocrafting", how: "The network crafts for you.", goal: true, learn: ["Put a Blank Pattern into the Pattern Encoding Terminal, lay out a recipe and encode it.", "Put the pattern into the Pattern Provider. The Molecular Assembler beside it does the crafting.", "The network needs a crafting CPU. One Crafting Storage block is the smallest.", "In the terminal, click a craftable item to order it.", "Try two logs in storage. Encode logs to planks with JEI +. Request eight planks, check the plan and press Start."], xp: 90, paidBefore: true, choose: true, reward: [["minecraft:glowstone", 8], ["ae2:cell_component_4k", 2], ["minecraft:diamond", 4]] },
  { id: "cell_16k", chapter: "network", parent: "cell_4k", item: "ae2:item_storage_cell_16k", title: "So much space", how: "Sixteen times the first cell.", side: true, learn: ["A cell holds 63 different items at most. Many small cells beat one big cell for a mixed collection."], xp: 120, reward: [["minecraft:quartz_block", 16]] },
  { id: "me_wireless", chapter: "network", parent: "autocraft", item: "ae2:wireless_terminal", title: "The network in your pocket", how: "Your whole storage, wherever you stand.", side: true, learn: ["Connect the Wireless Access Point to the network. It sets how far the terminal reaches."], xp: 120, reward: [["minecraft:ender_pearl", 8]] },
  { id: "dielectric", chapter: "power", parent: "power", item: "powah:dielectric_casing", title: "Black paste", how: "The base of every Powah machine.", xp: 60, reward: [["powah:dielectric_paste", 16]] },
  { id: "furnator", chapter: "power", parent: "dielectric", item: "powah:furnator_starter", title: "Burn everything", how: "A generator for coal, wood and charcoal.", learn: ["It gives power on its sides. A machine or cable beside it takes it.", "Put the fuel in by hand. A hopper fills the charging slot first, and nothing burns there."], xp: 60, reward: [["minecraft:coal", 32]] },
  { id: "powah_cell", chapter: "power", parent: "furnator", item: "powah:energy_cell_starter", title: "A place for power", how: "It stores a lot, and cables bring it anywhere.", xp: 60, reward: [["powah:energy_cable_starter", 12]] },
  { id: "orb", chapter: "power", parent: "powah_cell", item: "powah:steel_energized", title: "Lightning in a ball", how: "The orb turns simple things into better ones.", learn: ["Put the Energizing Rod within 4 blocks of the orb and give the rod power.", "Sneak to put the rod on an Energy Cell. Otherwise the cell opens.", "Right-click the orb with the items. The rod does the rest."], xp: 90, reward: [["minecraft:gold_ingot", 16]] },
  { id: "solar", chapter: "power", parent: "orb", item: "powah:solar_panel_starter", title: "Free energy", how: "Quiet power, as long as the sun shines.", learn: ["It must see the sky.", "Power leaves only at the bottom. Put a cable or a cell below it."], xp: 90, reward: [["minecraft:lapis_lazuli", 32]] },
  { id: "hardened", chapter: "power", parent: "orb", item: "powah:capacitor_hardened", title: "Second gear", how: "Energized steel opens the next tiers.", learn: ["Craft a generator with the one of the tier before in the middle to upgrade it."], xp: 90, reward: [["powah:steel_energized", 8]] },
  { id: "niotic", chapter: "power", parent: "hardened", item: "powah:crystal_niotic", title: "Charged diamonds", how: "The way to the fast tiers.", xp: 120, reward: [["minecraft:diamond", 4]] },
  { id: "flux", chapter: "power", parent: "niotic", item: "fluxnetworks:flux_plug", title: "Power without cables", how: "A plug takes power in, a point gives it out, at any distance in the same dimension.", learn: ["Put the plug against a generator or a battery, and the point against a machine.", "Everything that you place joins the same network by itself.", "An Energy Cell gives the power straight back to a point. In the cell's screen, open Configuration and set that side to Receive."], xp: 150, choose: true, reward: [["fluxnetworks:flux_core", 4], ["minecraft:ender_pearl", 16], ["minecraft:obsidian", 32]] },
  { id: "flux_storage", chapter: "power", parent: "flux", item: "fluxnetworks:basic_flux_storage", title: "A lake of power", how: "It holds 2 million FE for the whole flux network.", learn: ["Plugs fill it when the machines need less than you make.", "Flux Storage can be crafted up twice. Each size holds eight times as much."], xp: 150, reward: [["fluxnetworks:flux_block", 2]] },
  { id: "uraninite", chapter: "power", parent: "dielectric", item: "powah:uraninite", title: "Glowing fruit", how: "Fuel for the reactor.", xp: 120, reward: [["powah:uraninite", 8]] },
  { id: "reactor", chapter: "power", parent: "uraninite", item: "powah:reactor_starter", title: "Your own reactor", how: "The strongest power in the pack.", learn: ["Carry 36 reactor blocks and place one. The rest builds itself, 3 wide, 3 deep and 4 high.", "Put uraninite in as fuel. Water cools it, and blue ice cools it more.", "Coal and redstone make it hotter and stronger."], xp: 200, choose: true, reward: [["minecraft:blue_ice", 8], ["powah:uraninite", 16], ["minecraft:diamond", 8]] },
  { id: "glow", chapter: "network", parent: "certus", item: "minecraft:glowstone_dust", title: "Light on a branch", how: "AE2 and living soil need a lot of it.", xp: 100, reward: [["minecraft:glowstone", 8]] },
  { id: "amethyst", chapter: "orchard", parent: "glow", item: "minecraft:amethyst_shard", title: "Purple rain", how: "For spyglasses, tinted glass and decoration.", xp: 100, reward: [["minecraft:tinted_glass", 8]] },
  { id: "prismarine", chapter: "orchard", parent: "glow", item: "minecraft:prismarine_shard", title: "The sea in the sky", how: "Building blocks no ocean can give you here.", xp: 100, reward: [["minecraft:sea_lantern", 8]] },
  { id: "ink", chapter: "orchard", parent: "prismarine", item: "minecraft:ink_sac", title: "Black drops", how: "Dye, and books you can write in.", xp: 100, reward: [["minecraft:writable_book", 1]] },
  { id: "ice", chapter: "orchard", parent: "prismarine", item: "minecraft:packed_ice", title: "Cold feet", how: "Nine make packed ice, and nine of those blue ice. Boats love it.", xp: 100, reward: [["minecraft:snow_block", 16]] },
  { id: "honey", chapter: "orchard", parent: "glow", item: "minecraft:honeycomb", title: "Sweet tree", how: "For candles, and to keep copper from turning green.", xp: 100, reward: [["minecraft:honey_bottle", 4]] },
  { id: "phantom", chapter: "orchard", parent: "amethyst", item: "minecraft:phantom_membrane", title: "Sleepless leaves", how: "It repairs an elytra, and makes potions of slow falling.", xp: 100, reward: [["minecraft:feather", 16]] },
  { id: "sponge", chapter: "orchard", parent: "prismarine", item: "minecraft:sponge", title: "Soak it up", how: "It dries a whole pool with one block.", xp: 100, reward: [["minecraft:wet_sponge", 2]] },
  { id: "echo", chapter: "orchard", parent: "amethyst", item: "minecraft:echo_shard", title: "Whispers", how: "For a compass that shows where you died.", xp: 100, reward: [["minecraft:sculk", 8]] },
  { id: "diamond", chapter: "network", parent: "cube", item: "minecraft:diamond", title: "Diamonds on trees", how: "Slow, but it never runs out.", xp: 100, reward: [["minecraft:lapis_block", 4]] },
  { id: "diamond_hammer", chapter: "orchard", parent: "diamond", item: "sky_trees:diamond_hammer", title: "Hammer of dreams", how: "The fastest hammer, and the one that lasts.", xp: 100, reward: [["minecraft:experience_bottle", 8]] },
  { id: "emerald", chapter: "orchard", parent: "diamond", item: "minecraft:emerald", title: "Green with envy", how: "For trades with villagers.", xp: 100, reward: [["minecraft:golden_carrot", 16]] },
  { id: "experience", chapter: "orchard", parent: "emerald", item: "minecraft:experience_bottle", title: "Wisdom grows on trees", how: "Throw the bottles for enchanting levels.", xp: 100, reward: [["minecraft:book", 8]] },
  { id: "netherite", chapter: "orchard", parent: "diamond", item: "minecraft:netherite_ingot", title: "Ancient wood", how: "The rarest leaves of all. Let pots do it.", xp: 100, reward: [["minecraft:gold_ingot", 16]] },
  { id: "ender", chapter: "beyond", parent: "obsidian", item: "minecraft:ender_pearl", title: "Pearls on branches", how: "No Endermen needed.", xp: 120, reward: [["minecraft:arrow", 32]] },
  { id: "magnet", chapter: "beyond", parent: "ender", item: "sophisticatedbackpacks:magnet_upgrade", title: "Magnetic", how: "It pulls items on the ground into your backpack.", learn: ["It replaces the Pickup Upgrade, which is part of its recipe."], xp: 120, reward: [["minecraft:ender_pearl", 4]] },
  { id: "wireless", chapter: "beyond", parent: "ender", item: "toms_storage:ts.wireless_terminal", title: "Storage from afar", how: "Open your terminal without walking to it.", learn: ["Look at a terminal up to 16 blocks away and use the item."], xp: 120, reward: [["minecraft:glowstone", 8]] },
  { id: "eye", chapter: "beyond", parent: "ender", item: "minecraft:ender_eye", title: "It blinks", how: "You need five for the way to the End.", xp: 120, reward: [["minecraft:golden_apple", 2]] },
  { id: "spawner", chapter: "beyond", parent: "eye", item: "apothic_spawners:spawner", title: "Monsters on order", how: "A spawner that you can move, set and tune.", side: true, all: true, learn: ["Right-click it with a spawn egg to choose the monster. The shop sells eggs, and a sword with Capturing sometimes drops one.", "Right-click it with an item to change it. Sugar and a Clock make it faster, and a Fermented Spider Eye brings more at once.", "A Comparator lets redstone switch it. A Soul Lantern lets it work in the light.", "Quartz in your other hand reverses the change. Point at an item to read what it does.", "A Mega Torch does not stop it. To move it, break it with Silk Touch."], xp: 200, choose: true, reward: [["minecraft:sugar", 16], ["minecraft:blaze_spawn_egg", 1], ["minecraft:slime_spawn_egg", 1]] },
  { id: "model", chapter: "lab", parent: "eye", item: "hostilenetworks:data_model", title: "Know your enemy", how: "A model of a monster. Machines learn from it what the monster drops.", learn: ["Eight drops of the monster around a framework make its model. The drops can come from trees.", "There are models of the Zombie, Skeleton, Creeper, Spider, Witch, Guardian, Enderman, Blaze, Ghast, Wither Skeleton, Shulker, Evoker and Ender Dragon."], xp: 120, reward: [["minecraft:gold_ingot", 8]] },
  { id: "simulation", chapter: "lab", parent: "model", item: "hostilenetworks:sim_chamber", title: "Only a simulation", how: "It fights the monster in your place, with power and Prediction Matrices.", learn: ["Put the model in first, then the matrices. A hopper on an empty chamber puts matrices into the slot of the model.", "Power goes in at every side. A hopper below takes the results.", "Click the line with the progress to switch to training. Then each run makes the model better instead of making a Prediction.", "A new model succeeds 1 time in 20. After 48 training runs it is 1 in 5, and after 348 it is 2 in 3."], xp: 150, reward: [["hostilenetworks:prediction_matrix", 32]] },
  { id: "fabricator", chapter: "lab", parent: "simulation", item: "hostilenetworks:loot_fabricator", title: "Made to order", how: "It turns a Prediction into the drop you choose.", learn: ["Put a Prediction in, then click the drop you want.", "It forgets your choice when it runs out of Predictions."], xp: 200, choose: true, reward: [["minecraft:diamond", 8], ["minecraft:ender_pearl", 16], ["minecraft:gold_ingot", 32]] },
  { id: "heads", chapter: "lab", parent: "fabricator", item: "minecraft:creeper_head", title: "Head hunter", how: "Heads that no monster drops by itself.", all: true, xp: 200, reward: [["minecraft:tnt", 16]] },
  { id: "totem", chapter: "lab", parent: "fabricator", item: "minecraft:totem_of_undying", title: "Second chance", how: "Hold it, and it saves you from death once.", xp: 250, reward: [["minecraft:golden_apple", 4]] },
  { id: "sulfur", chapter: "orchard", parent: "glow", item: "mekanism:dust_sulfur", title: "A strange smell", how: "Mekanism makes acid from it, for the best ore processing.", xp: 100, reward: [["minecraft:gunpowder", 16]] },
  { id: "nether", chapter: "beyond", parent: "obsidian", item: "minecraft:netherrack", title: "Into the Nether", how: "Soul sand and wither skulls for the last block are there.", xp: 120, choose: true, reward: [["minecraft:golden_apple", 2], ["minecraft:obsidian", 16], ["minecraft:quartz", 32]] },
  { id: "soul", chapter: "beyond", parent: "nether", item: "minecraft:soul_sand", title: "Lost souls", how: "Nether wart grows on it, and the Wither needs it.", side: true, xp: 120, reward: [["minecraft:nether_wart", 8]] },
  { id: "magma", chapter: "beyond", parent: "nether", item: "minecraft:magma_cream", title: "Hot jelly", how: "For fire resistance and magma blocks.", side: true, xp: 120, reward: [["minecraft:magma_block", 8]] },
  { id: "ghast", chapter: "beyond", parent: "soul", item: "minecraft:ghast_tear", title: "Tears of joy", how: "For regeneration and end crystals.", side: true, xp: 120, reward: [["minecraft:glass_bottle", 8]] },
  { id: "breeze", chapter: "beyond", parent: "ice", item: "minecraft:breeze_rod", title: "Fresh wind", how: "Each rod gives four wind charges to jump with.", side: true, xp: 120, reward: [["minecraft:wind_charge", 16]] },
  { id: "skull", chapter: "beyond", parent: "soul", item: "minecraft:wither_skeleton_skull", title: "Bad harvest", how: "Three of these and four soul sand call the Wither.", side: true, learn: ["Build a T from 4 Soul Sand and put 3 skulls on top. Do it far away from your base."], xp: 150, reward: [["minecraft:golden_apple", 4]] },
  { id: "living_soil", chapter: "beyond", parent: "eye", item: "sky_trees:living_soil", title: "It moves", how: "Use it on a pot. The tree grows four times as fast.", xp: 40, reward: [["minecraft:slime_ball", 8]] },
  { id: "end_gate", chapter: "beyond", parent: "eye", item: "sky_trees:end_gate", title: "A door in the void", how: "The portal can never be removed, so choose its place well.", xp: 120, reward: [["minecraft:ender_pearl", 8]] },
  { id: "end", chapter: "beyond", parent: "end_gate", item: "minecraft:end_stone", title: "The End", how: "Step through the gate.", goal: true, xp: 120, paidBefore: true, choose: true, reward: [["minecraft:diamond", 8], ["minecraft:ender_pearl", 16], ["minecraft:shulker_shell", 2]] },
  { id: "end_stone", chapter: "beyond", parent: "end", item: "minecraft:end_stone_bricks", title: "Pale garden", how: "All the end stone you want, without the trip.", side: true, xp: 120, reward: [["minecraft:end_rod", 8]] },
  { id: "chorus", chapter: "beyond", parent: "end_stone", item: "minecraft:popped_chorus_fruit", title: "Pop", how: "Eat one and you land somewhere else. Smelt it for purple blocks.", side: true, xp: 120, reward: [["minecraft:purpur_block", 32]] },
  { id: "shulker", chapter: "beyond", parent: "chorus", item: "minecraft:shulker_box", title: "The box that remembers", how: "It keeps its items when you break it.", side: true, xp: 150, reward: [["minecraft:shulker_shell", 2]] },
  { id: "wings", chapter: "beyond", parent: "end", item: "minecraft:elytra", title: "Wings", how: "End ships carry them, far out from the main island.", xp: 120, choose: true, reward: [["minecraft:firework_rocket", 64], ["minecraft:phantom_membrane", 8], ["minecraft:golden_apple", 4]] },
  { id: "earth_core", chapter: "heart", parent: "terminal", item: "sky_trees:earth_core", title: "Core of Earth", how: "The first of three cores: one of each block.", goal: true, xp: 300, choose: true, reward: [["minecraft:experience_bottle", 16], ["minecraft:diamond", 8], ["minecraft:golden_apple", 4]] },
  { id: "life_core", chapter: "heart", parent: "eye", item: "sky_trees:life_core", title: "Core of Life", how: "The core of living things.", goal: true, xp: 300, choose: true, reward: [["minecraft:experience_bottle", 16], ["minecraft:ghast_tear", 4], ["minecraft:golden_apple", 4]] },
  { id: "machine_core", chapter: "heart", parent: "autocraft", item: "sky_trees:machine_core", title: "Core of Machines", how: "The biggest core. Let the network do the work.", goal: true, xp: 300, choose: true, reward: [["minecraft:experience_bottle", 16], ["minecraft:netherite_ingot", 1], ["ae2:cell_component_16k", 2]] },
  { id: "heart", chapter: "heart", parent: "machine_core", item: "sky_trees:heart_of_the_sky", title: "Heart of the Sky", how: "It took a whole factory. It is also the middle of something bigger: the Crown.", goal: true, xp: 300, paidBefore: true, reward: [["minecraft:enchanted_golden_apple", 4], ["minecraft:firework_rocket", 64]] },
  { id: "orchard_seal", chapter: "crown", parent: "heart", item: "sky_trees:orchard_seal", title: "Seal of the Orchard", how: "The best your trees give.", goal: true, xp: 300, choose: true, reward: [["minecraft:experience_bottle", 32], ["minecraft:golden_apple", 4], ["minecraft:diamond", 8]] },
  { id: "kitchen_seal", chapter: "crown", parent: "orchard_seal", item: "sky_trees:kitchen_seal", title: "Seal of the Kitchen", how: "A feast of eight dishes, and the knife that made them.", goal: true, learn: ["Ham comes from pigs that you kill with a knife."], xp: 300, choose: true, reward: [["minecraft:experience_bottle", 32], ["minecraft:golden_apple", 4], ["minecraft:diamond", 8]] },
  { id: "builder_seal", chapter: "crown", parent: "kitchen_seal", item: "sky_trees:builder_seal", title: "Seal of the Builder", how: "Everything that shaped your islands.", goal: true, xp: 300, choose: true, reward: [["minecraft:experience_bottle", 32], ["minecraft:golden_apple", 4], ["minecraft:diamond", 8]] },
  { id: "storage_seal", chapter: "crown", parent: "builder_seal", item: "sky_trees:storage_seal", title: "Seal of the Vault", how: "The best of every chest and backpack.", goal: true, xp: 300, choose: true, reward: [["minecraft:experience_bottle", 32], ["minecraft:golden_apple", 4], ["minecraft:diamond", 8]] },
  { id: "hunter_seal", chapter: "crown", parent: "storage_seal", item: "sky_trees:hunter_seal", title: "Seal of the Hunter", how: "Trophies from the lab and from the End.", goal: true, xp: 300, choose: true, reward: [["minecraft:experience_bottle", 32], ["minecraft:golden_apple", 4], ["minecraft:diamond", 8]] },
  { id: "power_seal", chapter: "crown", parent: "orchard_seal", item: "sky_trees:power_seal", title: "Seal of Power", how: "From starlight to flux.", goal: true, learn: ["Nitro Crystals need 20 million FE in the orb. Several strong rods share the work.", "The better tiers of Powah are crafted from the tier before."], xp: 300, choose: true, reward: [["minecraft:experience_bottle", 32], ["minecraft:golden_apple", 4], ["minecraft:diamond", 8]] },
  { id: "network_seal", chapter: "crown", parent: "power_seal", item: "sky_trees:network_seal", title: "Seal of the Network", how: "The far end of AE2.", goal: true, xp: 300, choose: true, reward: [["minecraft:experience_bottle", 32], ["minecraft:golden_apple", 4], ["minecraft:diamond", 8]] },
  { id: "machine_seal", chapter: "crown", parent: "network_seal", item: "sky_trees:machine_seal", title: "Seal of the Machines", how: "The best Mekanism machines, one of each.", goal: true, learn: ["Order the parts from your network. Patterns work for machines too: put the Pattern Provider against the machine."], xp: 300, choose: true, reward: [["minecraft:experience_bottle", 32], ["minecraft:golden_apple", 4], ["minecraft:diamond", 8]] },
  { id: "crown", chapter: "crown", parent: "machine_seal", item: "sky_trees:sky_crown", title: "Crown of the Sky", how: "All of it in one thing. Right-click it, and the sky is yours.", goal: true, learn: ["It lets you fly as in creative mode. Jump twice to take off.", "Right-click it again to stop. You keep flying after a death, even without the crown in your hand."], xp: 1000, reward: [["minecraft:enchanted_golden_apple", 8], ["minecraft:firework_rocket", 64]] },
  { id: "metals", chapter: "challenges", parent: "osmium", item: "minecraft:iron_block", title: "Heavy metal", how: "One block of each metal.", all: true, xp: 200, choose: true, reward: [["minecraft:experience_bottle", 16], ["minecraft:netherite_ingot", 1], ["minecraft:diamond", 8]] },
  { id: "gems", chapter: "challenges", parent: "diamond", item: "minecraft:diamond_block", title: "Shiny", how: "One block of each gem.", all: true, xp: 200, choose: true, reward: [["minecraft:experience_bottle", 16], ["minecraft:totem_of_undying", 1], ["minecraft:emerald", 16]] },
  { id: "enchant", chapter: "challenges", parent: "experience", item: "minecraft:enchanting_table", title: "A little magic", how: "Enchant any tool or armour.", learn: ["Place 15 bookshelves around the table, with one block of air between them and the table."], xp: 150, reward: [["minecraft:lapis_lazuli", 32]] },
  { id: "brew", chapter: "challenges", parent: "soul", item: "minecraft:brewing_stand", title: "Bubbling", how: "Brew any potion.", learn: ["Nether wart first, then the ingredient that sets the effect."], xp: 150, reward: [["minecraft:glistering_melon_slice", 4]] },
  { id: "beacon", chapter: "challenges", parent: "skull", item: "minecraft:beacon", title: "Light of the sky", how: "Build a pyramid of metal blocks and put a beacon on top.", learn: ["The smallest pyramid is 3 by 3 blocks of iron, gold, diamond, emerald or netherite.", "Give it an ingot to choose the effect."], xp: 300, reward: [["minecraft:diamond", 16]] },
  { id: "netherite_set", chapter: "challenges", parent: "netherite", item: "minecraft:netherite_chestplate", title: "Dressed for anything", how: "A full set of netherite armour.", all: true, learn: ["Each piece needs a diamond piece, an ingot and an upgrade template at a smithing table.", "This pack has a recipe for the first template."], xp: 300, choose: true, reward: [["minecraft:enchanted_golden_apple", 1], ["minecraft:totem_of_undying", 1], ["minecraft:netherite_ingot", 2]] },
  { id: "star", chapter: "challenges", parent: "heart", item: "minecraft:nether_star", title: "Written in the stars", how: "The rarest tree of all.", xp: 500, reward: [["minecraft:nether_star", 1]] },
  { id: "forest", chapter: "challenges", parent: "heart", item: "sky_trees:iron_sapling", title: "The whole forest", how: "Hold a sapling of every tree once.", all: true, xp: 1000, reward: [["minecraft:enchanted_golden_apple", 4], ["minecraft:netherite_ingot", 4]] },
];

/** A finished quest pays coins by its XP. */
export const coins = (q: Quest) => Math.max(1, Math.round(q.xp / 20));

/** What the shop sells. An offer opens with the quest `after`, so nothing can be bought before its time. */
export interface Offer {
  id: string;
  item: string;
  count: number;
  price: number;
  after?: string;
  /** For an item whose own name says too little. */
  name?: string;
  /** Item components in the form of the give command. */
  extra?: string;
}
export const OFFERS: Offer[] = [
  { id: "bone_meal", item: "minecraft:bone_meal", count: 32, price: 1 },
  { id: "dirt", item: "minecraft:dirt", count: 32, price: 1, after: "dirt" },
  { id: "torch", item: "minecraft:torch", count: 32, price: 1, after: "furnace" },
  { id: "steak", item: "minecraft:cooked_beef", count: 16, price: 2, after: "bread" },
  { id: "iron", item: "minecraft:iron_ingot", count: 16, price: 3, after: "iron" },
  { id: "redstone", item: "minecraft:redstone", count: 32, price: 3, after: "copper" },
  { id: "name_tag", item: "minecraft:name_tag", count: 1, price: 4, after: "leather" },
  { id: "saddle", item: "minecraft:saddle", count: 1, price: 4, after: "leather" },
  { id: "cow", item: "minecraft:cow_spawn_egg", count: 1, price: 5, after: "island" },
  { id: "sheep", item: "minecraft:sheep_spawn_egg", count: 1, price: 5, after: "island" },
  { id: "chicken", item: "minecraft:chicken_spawn_egg", count: 1, price: 5, after: "island" },
  { id: "bee", item: "minecraft:bee_spawn_egg", count: 1, price: 6, after: "honey" },
  { id: "villager", item: "minecraft:villager_spawn_egg", count: 1, price: 15, after: "nether" },
  { id: "pearl", item: "minecraft:ender_pearl", count: 8, price: 6, after: "ender" },
  { id: "zombie", item: "minecraft:zombie_spawn_egg", count: 1, price: 10, after: "eye" },
  { id: "skeleton", item: "minecraft:skeleton_spawn_egg", count: 1, price: 10, after: "eye" },
  { id: "creeper", item: "minecraft:creeper_spawn_egg", count: 1, price: 12, after: "eye" },
  { id: "blaze", item: "minecraft:blaze_spawn_egg", count: 1, price: 15, after: "nether" },
  { id: "enderman", item: "minecraft:enderman_spawn_egg", count: 1, price: 20, after: "end" },
  { id: "golden_apple", item: "minecraft:enchanted_golden_apple", count: 1, price: 20, after: "diamond" },
  { id: "mending", item: "minecraft:enchanted_book", count: 1, price: 15, after: "enchant", name: "Mending book", extra: '[stored_enchantments={"minecraft:mending":1}]' },
  { id: "silk_touch", item: "minecraft:enchanted_book", count: 1, price: 10, after: "experience", name: "Silk Touch book", extra: '[stored_enchantments={"minecraft:silk_touch":1}]' },
  { id: "sea", item: "minecraft:heart_of_the_sea", count: 1, price: 15, after: "prismarine" },
  { id: "totem", item: "minecraft:totem_of_undying", count: 1, price: 20, after: "skull" },
];
