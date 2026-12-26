/**
 * The steps of each quest, in the order to do them. Steps from the tables of trees.ts, gear.ts and extras.ts
 * write themselves. A step is done once its item was in the inventory. The last step finishes the quest.
 */
import { CORES, HEART, MACHINES, SOILS } from "./extras.ts";
import { named } from "./guide.ts";
import { PATTERNS, STORAGE_RECIPES, TOOLS } from "./gear.ts";
import { TREES } from "./trees.ts";

export interface Step {
  /** Any one of these counts. */
  items: string[];
  /** Short: it is also the goal at the top of the screen. */
  does: string;
  tip?: string;
  /** The tree this step plants. */
  tree?: string;
}

const M = "minecraft:";
const step = (item: string, does: string, tip?: string): Step => ({ items: [item], does, tip });
const label = (id: string) => (id.startsWith("#") ? named(id.slice(1)) : named(id));
const parts = (pattern: string[], key: Record<string, string>) =>
  Object.entries(Object.groupBy(pattern.join("").replaceAll(" ", ""), (letter) => label(key[letter])))
    .map(([name, cells]) => `${cells!.length} ${name}`).join(", ");
const recipe = (item: string, pattern: string[], key: Record<string, string>) => step(item, `Craft ${named(item)}`, parts(pattern, key));

function grow(id: string): Step[] {
  const tree = TREES.find((t) => t.id === id)!;
  return [
    { ...step(`sky_trees:${id}_sapling`, `Craft ${tree.name} Sapling`, `${named(tree.from)} in the middle, 8 ${named(tree.ring)} around it`), tree: id },
    step(tree.drop, `Grow the ${tree.name} Tree for ${named(tree.drop)}`, `1 in ${Math.round(1 / tree.chance)} leaves. Crouch beside it to grow it`),
  ];
}
function tool(id: string): Step {
  const t = TOOLS.find((x) => x.id === id)!;
  return recipe(`sky_trees:${id}`, PATTERNS[t.kind], { "#": t.material, S: "minecraft:stick" });
}
const ours = (list: { id: string; pattern: string[]; key: Record<string, string> }[], id: string) => {
  const r = list.find((x) => x.id === id)!;
  return recipe(`sky_trees:${id}`, r.pattern, r.key);
};
const storage = (id: string) => {
  const r = STORAGE_RECIPES.find((x) => x.id === id)!;
  return recipe(r.result, r.pattern, r.key);
};
const core = (id: string) => {
  const c = CORES.find((x) => x.id === id)!;
  return [...c.parts.map((part) => step(part, `Get 1 ${named(part)}`)), step(`sky_trees:${id}`, `Craft ${c.name}`, "One of each, in the order above")];
};

export const STEPS: Record<string, Step[]> = {
  crook: [step(M + "stick", "Craft Stick", "Fell the oak, turn its logs into planks, and replant it"), tool("crook")],
  dirt: [step(M + "dirt", "Grow the Dirt Tree for Dirt", "Plant a Dirt Sapling from the chest, crouch beside it until it grows, then break its leaves with the crook")],
  stone: grow("stone"),
  furnace: [step(M + "furnace", "Craft Furnace", "8 Cobblestone")],
  hammer: [tool("stone_hammer")],
  sieve: [step("sky_trees:sieve", "Craft Sieve", "4 Planks, 4 Stick. Then right-click it with dirt or gravel")],
  iron: grow("iron"),
  backpack: [step(M + "string", "Get String", "Break leaves with the crook. You need 4"), storage("backpack")],

  copper: grow("copper"),
  pot: [
    step(M + "sand", "Get 8 Sand", "Hammer Cobblestone to Gravel, then Gravel to Sand"),
    ...grow("clay"),
    step(M + "brick", "Smelt 5 Brick", "From Clay Balls"),
    { items: TREES.map((t) => `sky_trees:${t.id}_pot`), does: "Craft any Tree Pot", tip: "5 Brick, 1 Dirt and a sapling of your choice. Put a hopper and a chest below it" },
  ],
  bread: [step(M + "wheat_seeds", "Get Wheat Seeds", "Sieve Dirt"), step(M + "wheat", "Harvest 8 Wheat", "Use a hoe on dirt near water. Hold right-click with bone meal to grow and harvest"), step(M + "bread", "Craft Bread", "3 Wheat")],
  leather: [step(M + "wheat", "Harvest 8 Wheat", "Hold right-click with bone meal on the crop"), ...grow("leather")],
  silk: [step(M + "string", "Get 8 String", "Break leaves with the crook"), ...grow("string")],
  feather: grow("feather"),
  iron_crook: [step(M + "iron_ingot", "Smelt 4 Iron Ingot"), tool("iron_crook")],
  paper: [step(M + "sugar_cane", "Harvest 3 Sugar Cane", "Crouch beside it, or use bone meal on it"), step(M + "paper", "Craft 3 Paper", "3 Sugar Cane"), step(M + "book", "Craft Book", "3 Paper, 1 Leather")],
  travel: [step(M + "lodestone", "Craft Lodestone", "You need two of them to travel")],
  island: [
    ...grow("bone"),
    step(M + "bone_block", "Craft 4 Bone Block", "9 Bone Meal each. One Bone gives 3"),
    step(M + "hay_block", "Craft Hay Block", "9 Wheat"),
    step("sky_trees:meadow_island", "Craft Meadow Island", "4 Dirt, 4 Bone Block, 1 Hay Block. Place it away from home and right-click it with an empty hand"),
  ],
  soil: [step(M + "sugar_cane", "Harvest 8 Sugar Cane", "Plant the one from the chest beside water"), ...grow("slime"), ours(SOILS, "rich_soil")],
  osmium: [step(M + "iron_ingot", "Smelt 8 Iron Ingot"), ...grow("osmium")],
  obsidian: [
    step(M + "copper_ingot", "Smelt 8 Copper Ingot"),
    ...grow("redstone"),
    ...grow("lapis"),
    step(M + "charcoal", "Smelt 8 Charcoal", "From logs"),
    ...grow("coal"),
    ...grow("obsidian"),
  ],

  terminal: [step(M + "glass", "Smelt 1 Glass", "From Sand"), storage("inventory_connector"), storage("storage_terminal")],
  bigger_chest: [
    step(M + "redstone_torch", "Craft Redstone Torch"),
    step("sophisticatedstorage:chest", "Craft a Sophisticated Chest", "8 Planks around a Redstone Torch"),
    step("sophisticatedstorage:basic_to_copper_tier_upgrade", "Craft Basic to Copper Tier Upgrade", "8 Copper Ingot, 1 Redstone Torch"),
  ],
  cables: [
    step("toms_storage:ts.inventory_cable", "Craft Inventory Cable", "4 Stick, 2 Planks, 2 Trapdoor, 1 Chest make 6"),
    storage("inventory_cable_connector"),
  ],
  pickup: [
    step(M + "sticky_piston", "Craft Sticky Piston", "1 Piston, 1 Slimeball"),
    step("sophisticatedbackpacks:upgrade_base", "Craft Upgrade Base", "4 String, 4 Iron Ingot, 1 Leather"),
    step("sophisticatedbackpacks:pickup_upgrade", "Craft Pickup Upgrade", "1 Sticky Piston, 2 String, 3 Redstone, 1 Upgrade Base"),
  ],
  crafting_terminal: [storage("crafting_terminal")],
  auto_hammer: [tool("iron_hammer"), step(M + "hopper", "Craft Hopper", "5 Iron Ingot, 1 Chest"), step(M + "piston", "Craft Piston", "3 Planks, 4 Cobblestone, 1 Iron Ingot, 1 Redstone"), ours(MACHINES, "auto_hammer")],
  auto_sieve: [ours(MACHINES, "auto_sieve")],
  power: [step("mekanism:ingot_osmium", "Smelt 1 Osmium Ingot"), step("mekanismgenerators:heat_generator", "Craft Heat Generator", "3 Iron Ingot, 2 Planks, 1 Osmium Ingot, 2 Copper Ingot, 1 Furnace. Heat it with lava beside it, or put coal in")],
  infuser: [step("mekanism:metallurgic_infuser", "Craft Metallurgic Infuser", "4 Iron Ingot, 2 Furnace, 2 Redstone, 1 Osmium Ingot. Put it at the front of the generator: only that side gives power")],
  cable: [step("mekanism:basic_universal_cable", "Craft Basic Universal Cable")],
  crusher: [step("mekanism:crusher", "Craft Crusher")],
  battery: [step("mekanism:basic_energy_cube", "Craft Basic Energy Cube")],
  steel: [
    step("mekanism:enriched_iron", "Make Enriched Iron", "In the infuser: 1 Iron Ingot and 1 Coal"),
    step("mekanism:dust_steel", "Make Steel Dust", "In the infuser: 1 Enriched Iron and 1 Coal"),
    step("mekanism:ingot_steel", "Smelt Steel Ingot", "You need 4 for the next quest"),
  ],
  enrichment: [
    step("mekanism:alloy_infused", "Make 4 Infused Alloy", "In the infuser: 1 Copper Ingot and 1 Redstone each. Empty the carbon first"),
    step("mekanism:basic_control_circuit", "Make 2 Basic Control Circuit", "In the infuser: 1 Osmium Ingot and 2 Redstone each"),
    step("mekanism:steel_casing", "Craft Steel Casing", "4 Steel Ingot, 4 Glass, 1 Osmium Ingot"),
    step("mekanism:enrichment_chamber", "Craft Enrichment Chamber", "4 Infused Alloy, 2 Basic Control Circuit, 2 Iron Ingot, 1 Steel Casing"),
  ],

  certus: [...grow("sand"), ...grow("gold"), step(M + "gold_ingot", "Smelt 8 Gold Ingot"), ...grow("quartz"), ...grow("certus")],
  cube: [
    ...grow("sky_stone"),
    step(M + "diamond", "Get 1 Diamond", "Sieve Dust, or ring a Gold Sapling with 8 Lapis Block"),
    step("ae2:mysterious_cube", "Craft Mysterious Cube", "4 Sky Stone, 4 Certus Quartz Crystal, 1 Diamond"),
    step("ae2:logic_processor_press", "Break the cube for the presses", "Place it and use a pickaxe. You get all four"),
  ],
  inscriber: [
    step("ae2:inscriber", "Craft Inscriber", "5 Iron Ingot, 2 Piston, 1 Copper Ingot. Put it at the front of a generator"),
    step("ae2:certus_quartz_dust", "Cut Certus Quartz Dust", "Certus Quartz Crystal in a stonecutter"),
    step("ae2:silicon", "Smelt Silicon", "From Certus Quartz Dust"),
    step("ae2:printed_silicon", "Print Silicon", "In the inscriber: Silicon Press outside, Silicon in the middle"),
    step("ae2:printed_logic_processor", "Print a Logic Circuit", "In the inscriber: Logic Press outside, Gold Ingot in the middle"),
    step("ae2:logic_processor", "Press a Logic Processor", "In the inscriber: both prints outside, Redstone in the middle"),
  ],
  controller: [
    step("ae2:charger", "Craft Charger", "5 Iron Ingot, 2 Copper Ingot. It takes power on every side but its open front"),
    step("ae2:charged_certus_quartz_crystal", "Charge a Certus Quartz Crystal", "Right-click the charger with it"),
    step("ae2:fluix_crystal", "Make 4 Fluix Crystal", "Drop 1 Charged Certus, 1 Redstone and 1 Quartz into water. It gives 2"),
    step("ae2:engineering_processor", "Press an Engineering Processor", "Like the logic one, with the Engineering Press and a Diamond"),
    step("ae2:smooth_sky_stone_block", "Smelt 4 Smooth Sky Stone"),
    step("ae2:controller", "Craft ME Controller", "4 Smooth Sky Stone, 4 Fluix Crystal, 1 Engineering Processor"),
  ],
  drive: [
    step("ae2:quartz_glass", "Craft Quartz Glass", "5 Certus Quartz Dust, 4 Glass"),
    step("ae2:energy_acceptor", "Craft Energy Acceptor", "4 Iron Ingot, 4 Quartz Glass, 1 Copper Ingot. It brings power into the network"),
    step("ae2:fluix_glass_cable", "Craft ME Glass Cable", "1 Quartz Fiber (6 Glass, 3 Certus Quartz Dust) and 2 Fluix Crystal"),
    step("ae2:drive", "Craft ME Drive", "4 Iron Ingot, 2 Engineering Processor, 2 ME Glass Cable"),
    step("ae2:cell_component_1k", "Craft 1k Storage Component", "4 Redstone, 4 Certus Quartz Crystal, 1 Logic Processor"),
    step("ae2:item_storage_cell_1k", "Craft 1k Storage Cell", "2 Quartz Glass, 3 Redstone, 1 Storage Component, 2 Iron Ingot, 1 Copper Ingot. Put it into the drive"),
    step("ae2:formation_core", "Craft Formation Core", "1 Certus Quartz Crystal, 1 Fluix Dust, 1 Logic Processor. A stonecutter makes the dust"),
    step("ae2:annihilation_core", "Craft Annihilation Core", "1 Quartz, 1 Fluix Dust, 1 Logic Processor"),
    step("ae2:terminal", "Craft ME Terminal", "Both cores, 1 Logic Processor and 1 Illuminated Panel. JEI shows the panel"),
  ],
  cell_4k: [step("ae2:cell_component_4k", "Craft 4k Storage Component"), step("ae2:item_storage_cell_4k", "Craft 4k Storage Cell")],
  autocraft: [
    step("ae2:calculation_processor", "Press a Calculation Processor", "Like the logic one, with the Calculation Press and a Certus Quartz Crystal"),
    step("ae2:pattern_provider", "Craft Pattern Provider", "4 Iron Ingot, 2 Crafting Table and both cores"),
    step("ae2:molecular_assembler", "Craft Molecular Assembler", "4 Iron Ingot, 2 Quartz Glass, 1 Crafting Table and both cores. Put it against the provider"),
    step("ae2:crafting_unit", "Craft Crafting Unit", "4 Iron Ingot, 2 Calculation Processor, 2 ME Glass Cable, 1 Logic Processor"),
    step("ae2:1k_crafting_storage", "Craft 1k Crafting Storage", "1 Crafting Unit, 1 Storage Component. One block is a small CPU"),
    step("ae2:pattern_encoding_terminal", "Craft Pattern Encoding Terminal", "ME Terminal, Crafting Table and Calculation Processor make a Crafting Terminal. Add an Engineering Processor"),
    step("ae2:blank_pattern", "Craft Blank Pattern", "2 Quartz Glass, 3 Glowstone Dust, 1 Certus Quartz Crystal, 2 Iron Ingot, 1 Copper Ingot. Write a recipe on it, then put it into the provider"),
  ],

  glow: grow("glowstone"),
  amethyst: grow("amethyst"),
  prismarine: grow("prismarine"),
  diamond: [step(M + "lapis_block", "Craft 8 Lapis Block", "9 Lapis Lazuli each"), ...grow("diamond")],
  diamond_hammer: [tool("diamond_hammer")],
  emerald: grow("emerald"),
  experience: grow("experience"),
  netherite: [...grow("netherite"), step(M + "netherite_ingot", "Craft Netherite Ingot", "4 Netherite Scrap, 4 Gold Ingot")],

  ender: grow("ender"),
  magnet: [step("sophisticatedbackpacks:magnet_upgrade", "Craft Magnet Upgrade", "2 Ender Pearl, 3 Iron Ingot, 1 Redstone, 1 Lapis Lazuli, 1 Pickup Upgrade")],
  wireless: [step(M + "spyglass", "Craft Spyglass", "2 Copper Ingot, 1 Amethyst Shard"), step("toms_storage:ts.wireless_terminal", "Craft Wireless Terminal")],
  eye: [
    step(M + "flint", "Get 8 Flint", "Sieve Gravel"),
    ...grow("gunpowder"),
    ...grow("blaze"),
    step(M + "ender_eye", "Craft Ender Eye", "1 Ender Pearl, 1 Blaze Powder"),
  ],
  nether: [
    step(M + "obsidian", "Get 10 Obsidian", "Build a frame, 4 wide and 5 high, without the corners"),
    step(M + "flint_and_steel", "Craft Flint And Steel", "1 Iron Ingot, 1 Flint. Use it inside the frame"),
    step(M + "netherrack", "Bring back Netherrack"),
  ],
  living_soil: [step(M + "glowstone", "Craft 2 Glowstone", "4 Glowstone Dust each. Sieve Dust for it"), ours(SOILS, "living_soil")],
  end_gate: [
    step(M + "diamond_block", "Craft Diamond Block", "9 Diamond"),
    step("sky_trees:end_gate", "Craft End Gate", "4 Sky Stone, 4 Ender Eye, 1 Diamond Block. Use one more eye on it"),
  ],
  end: [step(M + "end_stone", "Bring back End Stone", "Pack blocks, a bow and food. The way back is to beat the dragon, or to die")],
  wings: [step(M + "elytra", "Find an Elytra", "Beat the dragon, throw a pearl through the small gateway, and look for a ship")],

  earth_core: core("earth_core"),
  life_core: core("life_core"),
  machine_core: [...grow("tin"), ...grow("lead"), ...grow("fluorite"), ...grow("uranium"), ...core("machine_core")],
  heart: [
    step(M + "nether_star", "Beat the Wither for a Nether Star"),
    step(M + "dragon_breath", "Bottle Dragon's Breath", "Use an empty bottle on the dragon's purple cloud"),
    recipe(`sky_trees:${HEART.id}`, HEART.pattern, HEART.key),
  ],
};
