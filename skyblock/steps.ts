/**
 * The steps of each quest, in the order to do them. Steps from the tables of trees.ts, gear.ts and extras.ts
 * write themselves. A step is done once its item was in the inventory. The last step finishes the quest.
 */
import { CORES, CROWN, HEART, ISLANDS, MACHINES, MEGA_TORCH, SEALS, SOILS } from "./extras.ts";
import { named } from "./guide.ts";
import { FURNACES, PATTERNS, STORAGE_RECIPES, TOOLS } from "./gear.ts";
import { TIERS, TREES } from "./trees.ts";

export interface Step {
  /** Something to do instead of an item to get: the name of the game's achievement trigger. `items` is then only the picture. */
  when?: string;
  /** Something that only the mod can see: the name under which it reports the step. `items` is then only the picture. */
  own?: string;
  /** Any one of these counts. */
  items: string[];
  /** Short: it is also the goal at the top of the screen. */
  does: string;
  tip?: string;
  /** The tree this step plants. */
  tree?: string;
}

const M = "minecraft:";
const F = "farmersdelight:";
const P = "powah:";
const step = (item: string, does: string, tip?: string): Step => ({ items: [item], does, tip });
/** A deed, not an item. Only triggers without conditions, so nothing can be written wrong. */
const deed = (when: string, picture: string, does: string, tip?: string): Step => ({ when: `minecraft:${when}`, items: [picture], does, tip });
const label = (id: string) => (id.startsWith("#") ? named(id.slice(1)) : named(id));
const parts = (pattern: string[], key: Record<string, string>) =>
  Object.entries(Object.groupBy(pattern.join("").replaceAll(" ", ""), (letter) => label(key[letter])))
    .map(([name, cells]) => `${cells!.length} ${name}`).join(", ");
const recipe = (item: string, pattern: string[], key: Record<string, string>) => step(item, `Craft ${named(item)}`, parts(pattern, key));

function grow(id: string): Step[] {
  const tree = TREES.find((t) => t.id === id)!;
  return [
    { ...step(`sky_trees:${id}_sapling`, `Craft ${tree.name} Sapling`, `${named(tree.from)} in the middle, 8 ${named(tree.ring)} around it`), tree: id },
    step(tree.drop, `Grow the ${tree.name} Tree for ${named(tree.drop)}`, `${TIERS[tree.tier].name} tree: 1 in ${Math.round(1 / tree.chance)} leaves. Crouch beside it to grow it`),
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
const furnace = (id: string) => {
  const f = FURNACES.find((x) => x.id === id)!;
  return recipe(`sky_trees:${id}`, f.pattern, { ...f.parts, U: f.from[0] });
};
const storage = (id: string) => {
  const r = STORAGE_RECIPES.find((x) => x.id === id)!;
  return recipe(r.result, r.pattern, r.key);
};
const core = (id: string) => {
  const c = [...CORES, ...SEALS].find((x) => x.id === id)!;
  return [...c.parts.map((part) => step(part, `Get 1 ${named(part)}`)), step(`sky_trees:${id}`, `Craft ${c.name}`, "One of each, in the order above")];
};

/** Where the rarer part of an island comes from. */
const CENTERS: Record<string, string> = {
  "minecraft:apple": ". Oak Leaves drop it",
  "minecraft:cactus": ". Sieve Sand for it",
  "minecraft:melon": ". Sieve Dirt for the seeds",
  "minecraft:red_mushroom": ". Sieve Dirt for it",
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
    step("sky_trees:tree_pot", "Craft Tree Pot", "5 Brick. Put it on a chest and right-click it with dirt, a sapling and a hopper"),
  ],
  pot_rank: [
    step(M + "iron_ingot", "Smelt 8 Iron Ingot", "From Raw Iron"),
    { own: "pot_rank", items: ["sky_trees:tree_pot"], does: "Upgrade a Tree Pot", tip: "Open its screen with an empty hand and click Upgrade. The pot has to be empty, or the click takes the drops" },
  ],
  compost: [
    step("sky_trees:compost", "Craft Leaf Compost", "8 leaves of any kind around 1 Stick. Pots give both"),
  ],
  crucible: [
    step(M + "brick", "Smelt 7 Brick", "From Clay Balls"),
    step("sky_trees:crucible", "Craft Crucible", "7 Brick. Put it over a torch, and right-click it with 4 Cobblestone for each bucket of lava"),
  ],
  bread: [step(M + "wheat_seeds", "Get Wheat Seeds", "Sieve Dirt"), step(M + "wheat", "Harvest 8 Wheat", "Use a hoe on dirt near water. Hold right-click with bone meal to grow and harvest"), step(M + "bread", "Craft Bread", "3 Wheat")],
  leather: [step(M + "wheat", "Harvest 8 Wheat", "Hold right-click with bone meal on the crop"), ...grow("leather")],
  silk: [step(M + "string", "Get 8 String", "Break leaves with the crook"), ...grow("string")],
  feather: grow("feather"),
  iron_crook: [step(M + "iron_ingot", "Smelt 4 Iron Ingot"), tool("iron_crook")],
  paper: [step(M + "sugar_cane", "Harvest 3 Sugar Cane", "Crouch beside it, or use bone meal on it"), step(M + "paper", "Craft 3 Paper", "3 Sugar Cane"), step(M + "book", "Craft Book", "3 Paper, 1 Leather")],
  travel: [step(M + "lodestone", "Craft Lodestone", "8 Chiseled Stone Bricks, 1 Iron Ingot. You need two of them to travel")],
  island: [
    ...grow("bone"),
    step(M + "bone_block", "Craft 4 Bone Block", "9 Bone Meal each. One Bone gives 3"),
    step(M + "hay_block", "Craft Hay Bale", "9 Wheat"),
    step("sky_trees:meadow_island", "Craft Meadow Island", "4 Dirt, 4 Bone Block, 1 Hay Bale. Place it away from home and right-click it with an empty hand"),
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
    step(M + "redstone_torch", "Craft Redstone Torch", "1 Redstone Dust, 1 Stick"),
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
    step("sophisticatedbackpacks:pickup_upgrade", "Craft Pickup Upgrade", "1 Sticky Piston, 2 String, 3 Redstone Dust, 1 Upgrade Base"),
  ],
  crafting_terminal: [storage("crafting_terminal")],
  auto_hammer: [tool("iron_hammer"), step(M + "hopper", "Craft Hopper", "5 Iron Ingot, 1 Chest"), step(M + "piston", "Craft Piston", "3 Planks, 4 Cobblestone, 1 Iron Ingot, 1 Redstone Dust"), ours(MACHINES, "auto_hammer")],
  auto_sieve: [ours(MACHINES, "auto_sieve")],
  power: [step("mekanism:ingot_osmium", "Smelt 1 Osmium Ingot"), step("mekanismgenerators:heat_generator", "Craft Heat Generator", "3 Iron Ingot, 2 Planks, 1 Osmium Ingot, 2 Copper Ingot, 1 Furnace. Heat it with lava beside it, or put coal in")],
  infuser: [step("mekanism:metallurgic_infuser", "Craft Metallurgic Infuser", "4 Iron Ingot, 2 Furnace, 2 Redstone Dust, 1 Osmium Ingot. Put it at the front of the generator: only that side gives power")],
  cable: [step("mekanism:basic_universal_cable", "Craft Basic Universal Cable", "2 Steel Ingot, 1 Redstone Dust make 8")],
  crusher: [step("mekanism:crusher", "Craft Crusher", "4 Redstone Dust, 2 Basic Control Circuit, 2 Lava Bucket, 1 Steel Casing. A Crucible makes lava")],
  battery: [
    step(M + "gold_ingot", "Smelt 6 Gold Ingot", "Sieve Sand for Raw Gold, or grow the Gold Tree"),
    step("mekanism:energy_tablet", "Craft 2 Energy Tablet", "4 Redstone Dust, 3 Gold Ingot, 2 Infused Alloy each"),
    step("mekanism:basic_energy_cube", "Craft Basic Energy Cube", "4 Redstone Dust, 2 Energy Tablet, 2 Iron Ingot, 1 Steel Casing"),
  ],
  purify: [
    step("mekanism:electrolytic_core", "Craft Electrolytic Core", "5 Infused Alloy, 2 Osmium Dust, 1 Iron Dust, 1 Gold Dust"),
    step("mekanism:electrolytic_separator", "Craft Electrolytic Separator", "4 Iron Ingot, 2 Redstone Dust, 2 Infused Alloy, 1 Electrolytic Core"),
    step("mekanism:advanced_control_circuit", "Craft 2 Advanced Control Circuit", "2 Infused Alloy, 1 Basic Control Circuit each"),
    step("mekanism:purification_chamber", "Craft Purification Chamber", "4 Infused Alloy, 2 Advanced Control Circuit, 2 Osmium Ingot, 1 Enrichment Chamber"),
    { items: ["iron", "copper", "gold", "osmium", "tin", "lead", "uranium"].map((metal) => `mekanism:clump_${metal}`), does: "Purify any raw metal to clumps", tip: "Needs Oxygen from the separator" },
  ],
  wind: [
    step("mekanism:energy_tablet", "Craft 2 Energy Tablet", "4 Redstone Dust, 3 Gold Ingot, 2 Infused Alloy each"),
    step("mekanismgenerators:wind_generator", "Craft Wind Generator", "3 Osmium Ingot, 1 Infused Alloy, 2 Energy Tablet, 1 Basic Control Circuit"),
  ],
  sunlight: [
    step("mekanismgenerators:solar_panel", "Craft 3 Solar Panel", "3 Glass Pane, 2 Redstone Dust, 1 Infused Alloy, 3 Osmium Ingot each"),
    step("mekanismgenerators:solar_generator", "Craft Solar Generator", "3 Solar Panel, 2 Infused Alloy, 1 Iron Ingot, 2 Osmium Ingot, 1 Energy Tablet"),
  ],
  gas_power: [
    step("mekanism:electrolytic_core", "Craft Electrolytic Core", "5 Infused Alloy, 2 Osmium Dust, 1 Iron Dust, 1 Gold Dust"),
    step("mekanism:steel_casing", "Craft 2 Steel Casing", "4 Steel Ingot, 4 Glass, 1 Osmium Ingot each"),
    step("mekanismgenerators:gas_burning_generator", "Craft Gas-Burning Generator", "4 Osmium Ingot, 2 Infused Alloy, 2 Steel Casing, 1 Electrolytic Core"),
  ],
  steel: [
    step("mekanism:enriched_iron", "Make Enriched Iron", "In the infuser: 1 Iron Ingot and 1 Coal"),
    step("mekanism:dust_steel", "Make Steel Dust", "In the infuser: 1 Enriched Iron and 1 Coal"),
    step("mekanism:ingot_steel", "Smelt Steel Ingot", "You need 4 for the next quest"),
  ],
  enrichment: [
    step("mekanism:alloy_infused", "Make 4 Infused Alloy", "In the infuser: 1 Copper Ingot and 1 Redstone Dust each. Empty the carbon first"),
    step("mekanism:basic_control_circuit", "Make 2 Basic Control Circuit", "In the infuser: 1 Osmium Ingot and 2 Redstone Dust each"),
    step("mekanism:steel_casing", "Craft Steel Casing", "4 Steel Ingot, 4 Glass, 1 Osmium Ingot"),
    step("mekanism:enrichment_chamber", "Craft Enrichment Chamber", "4 Infused Alloy, 2 Basic Control Circuit, 2 Iron Ingot, 1 Steel Casing"),
  ],

  certus: [...grow("sand"), ...grow("gold"), step(M + "gold_ingot", "Smelt 8 Gold Ingot"), ...grow("quartz"), ...grow("certus")],
  cube: [
    ...grow("sky_stone"),
    step(M + "diamond", "Get 1 Diamond", "Sieve Dust, or ring a Gold Sapling with 8 Block of Lapis Lazuli"),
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
    step("ae2:fluix_crystal", "Make 4 Fluix Crystal", "Drop 1 Charged Certus, 1 Redstone Dust and 1 Quartz into water. It gives 2"),
    step("ae2:engineering_processor", "Press an Engineering Processor", "Like the logic one, with the Engineering Press and a Diamond"),
    step("ae2:smooth_sky_stone_block", "Smelt 4 Sky Stone Block", "From Sky Stone"),
    step("ae2:controller", "Craft ME Controller", "4 Sky Stone Block, 4 Fluix Crystal, 1 Engineering Processor"),
  ],
  drive: [
    step("ae2:quartz_glass", "Craft Quartz Glass", "5 Certus Quartz Dust, 4 Glass"),
    step("ae2:energy_acceptor", "Craft Energy Acceptor", "4 Iron Ingot, 4 Quartz Glass, 1 Copper Ingot. It brings power into the network"),
    step("ae2:fluix_glass_cable", "Craft ME Glass Cable", "1 Quartz Fiber (6 Glass, 3 Certus Quartz Dust) and 2 Fluix Crystal"),
    step("ae2:drive", "Craft ME Drive", "4 Iron Ingot, 2 Engineering Processor, 2 ME Glass Cable"),
    step("ae2:cell_component_1k", "Craft 1k Storage Component", "4 Redstone Dust, 4 Certus Quartz Crystal, 1 Logic Processor"),
    step("ae2:item_storage_cell_1k", "Craft 1k Storage Cell", "2 Quartz Glass, 3 Redstone Dust, 1 Storage Component, 2 Iron Ingot, 1 Copper Ingot. Put it into the drive"),
    step("ae2:formation_core", "Craft Formation Core", "1 Certus Quartz Crystal, 1 Fluix Dust, 1 Logic Processor. A stonecutter makes the dust"),
    step("ae2:annihilation_core", "Craft Annihilation Core", "1 Quartz, 1 Fluix Dust, 1 Logic Processor"),
    step("ae2:terminal", "Craft ME Terminal", "Both cores, 1 Logic Processor and 1 Illuminated Panel. JEI shows the panel"),
  ],
  cell_4k: [step("ae2:cell_component_4k", "Craft 4k Storage Component", "3 1k Storage Component, 4 Redstone Dust, 1 Calculation Processor, 1 Quartz Glass"), step("ae2:item_storage_cell_4k", "Craft 4k Storage Cell", "2 Quartz Glass, 3 Redstone Dust, 1 Storage Component, 2 Iron Ingot, 1 Copper Ingot")],
  autocraft: [
    step("ae2:calculation_processor", "Press a Calculation Processor", "Like the logic one, with the Calculation Press and a Certus Quartz Crystal"),
    step("ae2:pattern_provider", "Craft Pattern Provider", "4 Iron Ingot, 2 Crafting Table and both cores"),
    step("ae2:molecular_assembler", "Craft Molecular Assembler", "4 Iron Ingot, 2 Quartz Glass, 1 Crafting Table and both cores. Put it against the provider"),
    step("ae2:crafting_unit", "Craft Crafting Unit", "4 Iron Ingot, 2 Calculation Processor, 2 ME Glass Cable, 1 Logic Processor"),
    step("ae2:1k_crafting_storage", "Craft 1k Crafting Storage", "1 Crafting Unit, 1 Storage Component. One block is a small CPU"),
    step("ae2:pattern_encoding_terminal", "Craft Pattern Encoding Terminal", "ME Terminal, Crafting Table and Calculation Processor make a Crafting Terminal. Add an Engineering Processor"),
    step("ae2:blank_pattern", "Craft Blank Pattern", "2 Quartz Glass, 3 Glowstone Dust, 1 Certus Quartz Crystal, 2 Iron Ingot, 1 Copper Ingot. Write a recipe on it, then put it into the provider"),
  ],

  sleep: [
    step(M + "white_wool", "Craft 3 White Wool", "4 String each"),
    step(M + "white_bed", "Craft White Bed", "3 White Wool, 3 Planks"),
    deed("slept_in_bed", M + "white_bed", "Sleep in it", "Only at night"),
  ],
  wool: grow("wool"),
  breed: [deed("bred_animals", M + "wheat", "Feed two animals of one kind", "Wheat for cows and sheep")],
  stack_upgrade: [
    step(M + "copper_block", "Craft 8 Block of Copper", "9 Copper Ingot each"),
    step("sophisticatedbackpacks:upgrade_base", "Craft Upgrade Base", "4 String, 4 Iron Ingot, 1 Leather"),
    step("sophisticatedbackpacks:stack_upgrade_starter_tier", "Craft Stack Upgrade Starter Tier", "8 Block of Copper, 1 Upgrade Base"),
  ],
  bag_furnace: [
    step("sophisticatedbackpacks:upgrade_base", "Craft Upgrade Base", "4 String, 4 Iron Ingot, 1 Leather"),
    step("sophisticatedbackpacks:smelting_upgrade", "Craft Smelting Upgrade", "4 Redstone Dust, 3 Iron Ingot, 1 Furnace, 1 Upgrade Base"),
    furnace("iron_furnace_upgrade"),
  ],
  bag_crafting: [
    step("sophisticatedbackpacks:upgrade_base", "Craft Upgrade Base", "4 String, 4 Iron Ingot, 1 Leather"),
    step("sophisticatedbackpacks:crafting_upgrade", "Craft Crafting Upgrade", "1 Crafting Table, 2 Iron Ingot, 1 Upgrade Base, 1 Chest"),
  ],
  iron_backpack: [step("sophisticatedbackpacks:iron_backpack", "Craft Iron Backpack", "8 Iron Ingot around the backpack")],

  knife: [step(M + "flint", "Get 1 Flint", "Sieve Gravel"), step(`${F}flint_knife`, "Craft Flint Knife", "1 Flint, 1 Stick")],
  straw: [step(`${F}straw`, "Cut 4 Straw", "Break ripe Wheat with the knife"), step(`${F}canvas`, "Craft Canvas", "4 Straw")],
  crops: [
    step(`${F}cabbage_seeds`, "Find Cabbage Seeds", "Sieve Dirt"),
    step(`${F}tomato_seeds`, "Find Tomato Seeds", "Sieve Dirt"),
    step(`${F}rice`, "Find Rice", "Sieve Dirt"),
    step(`${F}onion`, "Find an Onion", "Sieve Dirt"),
  ],
  board: [step(`${F}cutting_board`, "Craft Cutting Board", "4 Planks, 2 Stick")],
  stove: [
    step(M + "campfire", "Craft Campfire", "3 Logs, 3 Stick, 1 Coal"),
    step(M + "bricks", "Craft 4 Bricks", "4 Brick each"),
    step(`${F}stove`, "Craft Stove", "3 Iron Ingot, 4 Bricks, 1 Campfire"),
  ],
  cooking_pot: [step(M + "wooden_shovel", "Craft Wooden Shovel", "1 Planks, 2 Stick"), step(`${F}cooking_pot`, "Craft Cooking Pot", "5 Iron Ingot, 2 Brick, 1 Wooden Shovel, 1 Water Bucket")],
  rice: [step(`${F}rice`, "Harvest Rice", "It grows on dirt in shallow water"), step(M + "bowl", "Craft a Bowl", "3 Planks make 4"), step(`${F}cooked_rice`, "Cook Rice", "1 Rice in the pot, and a Bowl")],
  soup: [
    step(M + "beetroot", "Harvest 1 Beetroot", "Sieve Dirt for the seeds"),
    step(M + "carrot", "Harvest 1 Carrot", "Sieve Dirt for the first one"),
    step(M + "potato", "Harvest 1 Potato", "Sieve Dirt for the first one"),
    step(`${F}cabbage`, "Harvest 1 Cabbage", "Sieve Dirt for the seeds"),
    step(`${F}vegetable_soup`, "Cook Vegetable Soup", "Beetroot, Carrot, Potato and Cabbage in the pot, and a Bowl"),
  ],
  burger: [
    step(`${F}tomato`, "Harvest 1 Tomato", "Sieve Dirt for the seeds"),
    step(`${F}minced_beef`, "Cut Minced Beef", "Raw Beef on the Cutting Board"),
    step(`${F}beef_patty`, "Fry a Beef Patty", "Right-click the top of a burning stove with it. It takes 30 seconds"),
    step(`${F}hamburger`, "Craft Hamburger", "1 Bread, 1 Beef Patty, 1 Cabbage, 1 Tomato, 1 Onion"),
  ],
  feast: [
    step(M + "baked_potato", "Bake 2 Potatoes", "In a furnace"),
    step(M + "cooked_mutton", "Cook 3 Mutton", "Sheep live on the Meadow Island"),
    step(M + "milk_bucket", "Milk a Cow", "Cows live on the Meadow Island. Use a bucket on one"),
    step(`${F}shepherds_pie_block`, "Craft Shepherd's Pie", "2 Baked Potato, 3 Cooked Mutton, 2 Onion, 1 Milk, 1 Bowl"),
  ],

  stick: [step("constructionstick:iron_stick", "Craft Iron Stick", "1 Iron Ingot, 2 Stick")],
  carry: [step(M + "barrel", "Craft Barrel", "6 Planks, 2 Wooden Slab")],
  mega_torch: [step(M + "glowstone", "Craft Glowstone", "4 Glowstone Dust. Sieve Dust for it"), recipe(`sky_trees:${MEGA_TORCH.id}`, MEGA_TORCH.pattern, MEGA_TORCH.key)],
  islands: ISLANDS.map((i) => step(`sky_trees:${i.id}_island`, `Craft ${i.name} Island`, `4 Dirt, 4 Bone Block, 1 ${named(i.center)}${CENTERS[i.center] ?? ""}`)),
  diamond_stick: [step("constructionstick:diamond_stick", "Craft Diamond Stick", "1 Diamond, 2 Stick")],
  elevator: [
    step(M + "ender_pearl", "Get 1 Ender Pearl", "From the Ender Tree, or from an Enderman"),
    step("elevatorid:elevator_white", "Craft White Elevator", "8 White Wool, 1 Ender Pearl. Make two"),
  ],
  factory_style: [step("factory_blocks:factory", "Craft Factory Block", "4 Iron Ingot, 4 Stone make 32")],
  xtone_style: [step("xtonesreworked:xtone_tile", "Craft Xtone Tile", "6 Stone Slab, 1 Stone make 8")],
  simply_light: [step("simplylight:illuminant_block", "Craft Illuminant Block", "4 Stone, 4 Glowstone, 1 Redstone Dust make 4")],
  extra_lights: [step("additional_lights:al_lamp_iron_block", "Craft Iron Lamp", "1 Glowstone, 1 Block of Iron make 4")],

  smelter: [step("mekanism:energized_smelter", "Craft Energized Smelter", "4 Infused Alloy, 2 Basic Control Circuit, 2 Glass, 1 Steel Casing")],
  factory: [step("mekanism:basic_smelting_factory", "Craft Basic Smelting Factory", "4 Infused Alloy, 2 Basic Control Circuit, 2 Iron Ingot, 1 Energized Smelter")],
  bio: [
    step(M + "hay_block", "Craft 8 Hay Bale", "9 Wheat each"),
    ...grow("bio_fuel"),
    step("mekanismgenerators:bio_generator", "Craft Bio Generator", "2 Infused Alloy, 2 Redstone Dust, 2 Bio Fuel, 2 Iron Ingot, 1 Basic Control Circuit"),
  ],
  jetpack: [
    ...grow("tin"),
    step("mekanism:basic_chemical_tank", "Craft Basic Chemical Tank", "4 Osmium Ingot, 4 Redstone Dust"),
    step("mekanism:electrolytic_core", "Craft Electrolytic Core", "5 Infused Alloy, 2 Osmium Dust, 1 Iron Dust, 1 Gold Dust"),
    step("mekanism:electrolytic_separator", "Craft Electrolytic Separator", "4 Iron Ingot, 2 Redstone Dust, 2 Infused Alloy, 1 Electrolytic Core"),
    step("mekanism:jetpack", "Craft Jetpack", "2 Steel Ingot, 3 Tin Ingot, 1 Basic Control Circuit, 1 Basic Chemical Tank"),
  ],
  atomic: [
    step("mekanism:enriched_diamond", "Make Enriched Diamond", "Diamond in the Enrichment Chamber"),
    step("mekanism:alloy_reinforced", "Make Reinforced Alloy", "In the infuser: Infused Alloy and Enriched Diamond"),
    step("mekanism:dust_obsidian", "Crush Obsidian", "In the crusher"),
    step("mekanism:dust_refined_obsidian", "Make Refined Obsidian Dust", "In the infuser: Obsidian Dust and Enriched Diamond"),
    step("mekanism:alloy_atomic", "Make Atomic Alloy", "In the infuser: Reinforced Alloy and Refined Obsidian Dust"),
  ],
  disassembler: [
    step("mekanism:osmium_compressor", "Craft Osmium Compressor", "4 Infused Alloy, 2 Advanced Control Circuit, 2 Bucket, 1 Steel Casing"),
    step("mekanism:ingot_refined_obsidian", "Make Refined Obsidian Ingot", "Its dust in the compressor, with Osmium"),
    step("mekanism:energy_tablet", "Craft Energy Tablet", "4 Redstone Dust, 3 Gold Ingot, 2 Infused Alloy"),
    step("mekanism:atomic_disassembler", "Craft Atomic Disassembler", "4 Infused Alloy, 1 Energy Tablet, 1 Atomic Alloy, 1 Refined Obsidian Ingot"),
  ],

  channels: [
    step("ae2:fluix_covered_cable", "Craft ME Covered Cable", "1 ME Glass Cable, 1 Wool"),
    step("ae2:fluix_covered_dense_cable", "Craft ME Dense Covered Cable", "4 ME Covered Cable"),
    step("ae2:fluix_smart_dense_cable", "Craft ME Dense Smart Cable", "1 ME Dense Covered Cable, 1 Redstone Dust, 1 Glowstone Dust"),
  ],
  buses: [
    step("ae2:import_bus", "Craft ME Import Bus", "2 Iron Ingot, 1 Piston, 1 Annihilation Core"),
    step("ae2:export_bus", "Craft ME Export Bus", "2 Iron Ingot, 1 Piston, 1 Formation Core"),
    step("ae2:interface", "Craft ME Interface", "4 Iron Ingot, 2 Glass and both cores"),
    step("ae2:storage_bus", "Craft ME Storage Bus", "2 Piston, 1 ME Interface"),
  ],
  fluix: grow("fluix"),
  silicon: grow("silicon"),
  cell_16k: [
    step("ae2:cell_component_16k", "Craft 16k Storage Component", "3 4k Storage Component, 4 Glowstone Dust, 1 Calculation Processor, 1 Quartz Glass"),
    step("ae2:item_storage_cell_16k", "Craft 16k Storage Cell", "2 Quartz Glass, 3 Redstone Dust, 1 Storage Component, 2 Iron Ingot, 1 Copper Ingot"),
  ],
  me_wireless: [
    step("ae2:fluix_pearl", "Craft Fluix Pearl", "4 Fluix Dust, 4 Fluix Crystal, 1 Ender Pearl"),
    step("ae2:wireless_receiver", "Craft Wireless Receiver", "1 Fluix Pearl, 3 Iron Ingot, 1 Quartz Fiber"),
    step("ae2:wireless_access_point", "Craft Wireless Access Point", "1 Wireless Receiver, 1 Calculation Processor, 1 ME Glass Cable"),
    step("ae2:dense_energy_cell", "Craft Dense Energy Cell", "8 Energy Cell, 1 Calculation Processor"),
    step("ae2:wireless_terminal", "Craft Wireless Terminal", "1 Wireless Receiver, 1 ME Terminal, 1 Dense Energy Cell"),
  ],

  dielectric: [
    step(`${P}dielectric_paste`, "Craft Dielectric Paste", "3 Coal, 2 Clay Ball, 1 Lava Bucket make 24"),
    step(M + "iron_bars", "Craft Iron Bars", "6 Iron Ingot make 16"),
    step(`${P}dielectric_rod`, "Craft Dielectric Rod", "6 Dielectric Paste, 3 Iron Bars standing in the middle"),
    step(`${P}dielectric_rod_horizontal`, "Craft Dielectric Rod (Horizontal)", "The same with the Iron Bars lying"),
    step(`${P}dielectric_casing`, "Craft Dielectric Casing", "4 Iron Ingot, 2 of each rod"),
  ],
  furnator: [
    step(`${P}capacitor_basic`, "Craft Basic Capacitor", "4 Iron Ingot, 2 Dielectric Paste, 1 Block of Redstone make 4"),
    step(`${P}capacitor_basic_tiny`, "Craft Basic Capacitor (Tiny)", "1 Basic Capacitor makes 2"),
    step(`${P}furnator_starter`, "Craft Furnator (Starter)", "5 Dielectric Paste, 2 tiny Capacitor, 1 Dielectric Casing, 1 Furnace"),
  ],
  powah_cell: [
    step(`${P}energy_cable_starter`, "Craft Energy Cable (Starter)", "6 horizontal Rod, 2 Iron Nugget, 1 tiny Capacitor make 12"),
    step(`${P}energy_cell_starter`, "Craft Energy Cell (Starter)", "4 Iron Ingot, 4 tiny Capacitor, 1 Dielectric Casing"),
  ],
  orb: [
    step(`${P}energizing_orb`, "Craft Energizing Orb", "5 Glass, 3 horizontal Rod, 1 Dielectric Casing"),
    step(`${P}energizing_rod_starter`, "Craft Energizing Rod (Starter)", "1 Quartz, 2 tiny Capacitor, 1 Dielectric Casing, 1 Rod"),
    step(`${P}steel_energized`, "Make Energized Steel", "Right-click the orb with 1 Iron Ingot, then with 1 Gold Ingot"),
  ],
  solar: [
    step(`${P}photoelectric_pane`, "Craft 3 Photoelectric Pane", "4 Dielectric Paste, 4 Lapis Lazuli, 1 Glass Pane each"),
    step(`${P}solar_panel_starter`, "Craft Solar Panel (Starter)", "3 Photoelectric Pane, 2 tiny Capacitor, 1 Dielectric Casing, 3 Dielectric Paste"),
  ],
  hardened: [
    step(`${P}capacitor_basic_large`, "Craft Basic Capacitor (Large)", "2 Basic Capacitor"),
    step(`${P}capacitor_hardened`, "Craft Hardened Capacitor", "4 Dielectric Paste, 4 Energized Steel, 1 large Capacitor"),
  ],
  niotic: [step(`${P}crystal_niotic`, "Make a Niotic Crystal", "1 Diamond in the orb")],
  flux: [
    step("fluxnetworks:flux_dust", "Craft 8 Flux Dust", "8 Redstone Dust around 1 Obsidian"),
    step("fluxnetworks:flux_core", "Craft 8 Flux Core", "4 Flux Dust, 4 Obsidian, 1 Eye of Ender make 4"),
    step("fluxnetworks:flux_block", "Craft Flux Block", "5 Flux Dust, 4 Flux Core"),
    step("fluxnetworks:flux_plug", "Craft Flux Plug", "4 Flux Core, 1 Flux Block"),
    step("fluxnetworks:flux_point", "Craft Flux Point", "4 Flux Core, 1 Block of Redstone"),
  ],
  flux_storage: [step("fluxnetworks:basic_flux_storage", "Craft Basic Flux Storage", "6 Flux Block, 2 Glass Pane")],
  spawner: [
    step("apothic_spawners:spawner", "Craft Apothic Spawner", "4 Obsidian, 4 Iron Bars, 1 Eye of Ender"),
    { items: ["zombie", "skeleton", "creeper", "blaze", "enderman", "spider", "slime", "witch", "cow", "sheep", "chicken", "pig"].map((m) => `minecraft:${m}_spawn_egg`), does: "Get a spawn egg", tip: "The shop on the Quest Map sells them for coins" },
  ],
  model: [
    step("hostilenetworks:blank_data_model", "Craft Model Framework", "4 Smooth Stone, 4 Redstone Dust, 1 Gold Ingot"),
    step("hostilenetworks:data_model", "Craft any Data Model", "8 drops of a monster around the framework, such as 8 Bone or 8 Gunpowder"),
  ],
  simulation: [
    step("hostilenetworks:prediction_matrix", "Craft Prediction Matrix", "4 Glass Pane, 1 Clay Ball, 1 Iron Ingot, 1 Gold Ingot make 16"),
    step("hostilenetworks:sim_chamber", "Craft Simulation Chamber", "2 Ender Pearl, 2 Lapis Lazuli, 1 Obsidian, 1 Glass Pane, 1 Comparator"),
    step("hostilenetworks:prediction", "Simulate a Prediction", "The model first, then the matrices, and power"),
  ],
  fabricator: [step("hostilenetworks:loot_fabricator", "Craft Loot Fabricator", "2 Diamond, 2 Gold Ingot, 1 Netherite Ingot, 1 Obsidian, 1 Comparator")],
  heads: [
    step(M + "creeper_head", "Fabricate a Creeper Head", "From a prediction of the Creeper Model"),
    step(M + "skeleton_skull", "Fabricate a Skeleton Skull", "From a prediction of the Skeleton Model"),
  ],
  totem: [step(M + "totem_of_undying", "Fabricate a Totem of Undying", "Evoker Model: 8 Block of Emerald around a framework")],
  uraninite: [...grow("lead"), ...grow("uraninite"), step(`${P}uraninite`, "Smelt Uraninite", "Or put it into the orb for twice as much")],
  reactor: [step(`${P}reactor_starter`, "Craft 36 Reactor (Starter)", "4 Uraninite, 4 tiny Capacitor, 1 Dielectric Casing make 4")],

  ink: grow("ink"),
  ice: [step(M + "glass", "Smelt 8 Glass"), ...grow("ice"), step(M + "packed_ice", "Craft Packed Ice", "9 Ice")],
  honey: [step(M + "sugar", "Craft 8 Sugar", "1 Sugar Cane each"), ...grow("honey")],
  sulfur: grow("sulfur"),
  phantom: grow("phantom"),
  sponge: [step(M + "honeycomb", "Get 8 Honeycomb", "From the Honey Tree"), ...grow("sponge")],
  echo: [step(M + "amethyst_block", "Craft 8 Block of Amethyst", "4 Amethyst Shard each"), ...grow("echo")],

  soul: grow("soul"),
  magma: grow("magma"),
  ghast: grow("ghast"),
  breeze: [step(M + "packed_ice", "Craft 8 Packed Ice", "9 Ice each"), ...grow("breeze")],
  skull: [step(M + "coal_block", "Craft 8 Block of Coal", "9 Coal each"), ...grow("skull")],
  end_stone: [...grow("end_stone"), step(M + "end_stone_bricks", "Craft End Stone Bricks", "4 End Stone")],
  chorus: [...grow("chorus"), step(M + "popped_chorus_fruit", "Smelt Popped Chorus Fruit")],
  shulker: [...grow("shulker"), step(M + "shulker_box", "Craft Shulker Box", "2 Shulker Shell, 1 Chest")],

  metals: [M + "iron_block", M + "copper_block", M + "gold_block", "mekanism:block_osmium", "mekanism:block_tin", "mekanism:block_lead", "mekanism:block_uranium", "mekanism:block_steel", M + "netherite_block"]
    .map((block) => step(block, `Craft ${named(block)}`, "9 Ingots")),
  gems: Object.entries({ [M + "diamond_block"]: 9, [M + "emerald_block"]: 9, [M + "lapis_block"]: 9, [M + "quartz_block"]: 4, [M + "amethyst_block"]: 4, "mekanism:block_fluorite": 9, "ae2:quartz_block": 4, "ae2:fluix_block": 4 })
    .map(([block, count]) => step(block, `Craft ${named(block)}`, `${count} of its gem`)),
  enchant: [
    step(M + "enchanting_table", "Craft Enchanting Table", "4 Obsidian, 2 Diamond, 1 Book"),
    step(M + "bookshelf", "Craft 15 Bookshelf", "6 Planks, 3 Book each"),
    deed("enchanted_item", M + "enchanted_book", "Enchant an item", "It needs levels and Lapis Lazuli"),
  ],
  brew: [
    step(M + "brewing_stand", "Craft Brewing Stand", "1 Blaze Rod, 3 Cobblestone"),
    step(M + "nether_wart", "Get Nether Wart", "It grows on Soul Sand"),
    deed("brewed_potion", M + "potion", "Brew a potion", "Water Bottles below, Nether Wart on top, Blaze Powder on the left"),
  ],
  beacon: [
    step(M + "nether_star", "Beat the Wither for a Nether Star"),
    step(M + "beacon", "Craft Beacon", "5 Glass, 3 Obsidian, 1 Nether Star"),
    deed("construct_beacon", M + "beacon", "Light the beacon", "On 9 metal blocks, under the open sky"),
  ],
  netherite_set: ["helmet", "chestplate", "leggings", "boots"].map((part) => step(`${M}netherite_${part}`, `Forge ${named(`x:netherite_${part}`)}`, "At a Smithing Table")),
  star: [step(M + "netherite_ingot", "Get 8 Netherite Ingot"), ...grow("star")],
  forest: TREES.map((t) => step(`sky_trees:${t.id}_sapling`, `Hold ${t.name} Sapling`)),

  glow: grow("glowstone"),
  amethyst: grow("amethyst"),
  prismarine: grow("prismarine"),
  diamond: [step(M + "lapis_block", "Craft 8 Block of Lapis Lazuli", "9 Lapis Lazuli each"), ...grow("diamond")],
  diamond_hammer: [tool("diamond_hammer")],
  emerald: grow("emerald"),
  experience: grow("experience"),
  netherite: [...grow("netherite"), step(M + "netherite_ingot", "Craft Netherite Ingot", "4 Netherite Scrap, 4 Gold Ingot")],

  ender: grow("ender"),
  magnet: [step("sophisticatedbackpacks:magnet_upgrade", "Craft Magnet Upgrade", "2 Ender Pearl, 3 Iron Ingot, 1 Redstone Dust, 1 Lapis Lazuli, 1 Pickup Upgrade")],
  wireless: [step(M + "spyglass", "Craft Spyglass", "2 Copper Ingot, 1 Amethyst Shard"), step("toms_storage:ts.wireless_terminal", "Craft Wireless Terminal", "4 Planks, 1 Comparator, 1 Spyglass, 1 Glowstone, 1 Glass, 1 Ender Pearl")],
  eye: [
    step(M + "flint", "Get 8 Flint", "Sieve Gravel"),
    ...grow("gunpowder"),
    ...grow("blaze"),
    step(M + "ender_eye", "Craft Eye of Ender", "1 Ender Pearl, 1 Blaze Powder"),
  ],
  nether: [
    step(M + "obsidian", "Get 10 Obsidian", "Build a frame, 4 wide and 5 high, without the corners"),
    step(M + "flint_and_steel", "Craft Flint and Steel", "1 Iron Ingot, 1 Flint. Use it inside the frame"),
    step(M + "netherrack", "Bring back Netherrack"),
  ],
  living_soil: [step(M + "glowstone", "Craft 2 Glowstone", "4 Glowstone Dust each. Sieve Dust for it"), ours(SOILS, "living_soil")],
  end_gate: [
    step(M + "diamond_block", "Craft Block of Diamond", "9 Diamond"),
    step("sky_trees:end_gate", "Craft End Gate", "4 Sky Stone, 4 Eye of Ender, 1 Block of Diamond. Use one more eye on it"),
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
  ...Object.fromEntries(SEALS.map((s) => [s.id, core(s.id)])),
  crown: [recipe(`sky_trees:${CROWN.id}`, CROWN.pattern, CROWN.key)],
};
