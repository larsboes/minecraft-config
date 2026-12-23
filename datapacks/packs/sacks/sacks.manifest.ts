/**
 * The single source of truth for the sacks pack (v2: one sack, tiers, unlocks).
 *
 * Add a material or a page, run `bun generate.ts`, reinstall. Advancements,
 * functions, recipes, menus and objectives all come from this file.
 * Design: docs/sacks.md.
 */

export type Material = {
  /** Objective suffix (`sack.<id>`) and file stem. Unique; never rename (counts live under it). */
  id: string;
  /** Item id without the namespace. */
  item: string;
  label: string;
};

export type Page = {
  id: string;
  label: string;
  color: string;
  /** Item shown for the page in the main menu. */
  icon: string;
  /** Upgrade that must be bought before this page collects; undefined = from the start. */
  unlock?: string;
  materials: Material[];
};

const m = (item: string, label: string, id = item): Material => ({ id, item, label });

/** Only raw bulk and furnace output: crafted blocks were made on purpose and stay out. */
export const PAGES: Page[] = [
  {
    id: "mining", label: "Mining", color: "gray", icon: "cobblestone",
    materials: [
      m("cobblestone", "Cobblestone"), m("cobbled_deepslate", "Cobbled Deepslate"),
      m("stone", "Stone"), m("deepslate", "Deepslate"), m("andesite", "Andesite"),
      m("diorite", "Diorite"), m("granite", "Granite"), m("tuff", "Tuff"),
      m("calcite", "Calcite"), m("dripstone_block", "Dripstone"), m("sandstone", "Sandstone"),
      m("red_sandstone", "Red Sandstone"), m("terracotta", "Terracotta"),
      m("obsidian", "Obsidian"), m("netherrack", "Netherrack"),
    ],
  },
  {
    id: "ores", label: "Ores & Gems", color: "aqua", icon: "diamond",
    materials: [
      m("coal", "Coal"), m("raw_iron", "Raw Iron"), m("raw_gold", "Raw Gold"),
      m("raw_copper", "Raw Copper"), m("redstone", "Redstone"), m("lapis_lazuli", "Lapis Lazuli"),
      m("diamond", "Diamond"), m("emerald", "Emerald"), m("amethyst_shard", "Amethyst Shard"),
      m("iron_nugget", "Iron Nugget"), m("gold_nugget", "Gold Nugget"),
    ],
  },
  {
    id: "smelted", label: "Smelted", color: "gold", icon: "iron_ingot",
    materials: [
      m("iron_ingot", "Iron Ingot"), m("gold_ingot", "Gold Ingot"), m("copper_ingot", "Copper Ingot"),
      m("glass", "Glass"), m("smooth_stone", "Smooth Stone"), m("brick", "Brick"),
      m("charcoal", "Charcoal"),
    ],
  },
  {
    id: "earth", label: "Earth", color: "yellow", icon: "dirt",
    materials: [
      m("dirt", "Dirt"), m("coarse_dirt", "Coarse Dirt"), m("rooted_dirt", "Rooted Dirt"),
      m("mud", "Mud"), m("gravel", "Gravel"), m("sand", "Sand"), m("red_sand", "Red Sand"),
      m("clay_ball", "Clay"), m("flint", "Flint"), m("moss_block", "Moss Block"),
      m("snowball", "Snowball"),
    ],
  },
  {
    id: "forest", label: "Forest", color: "green", icon: "oak_log",
    materials: [
      m("oak_log", "Oak Log"), m("spruce_log", "Spruce Log"), m("birch_log", "Birch Log"),
      m("jungle_log", "Jungle Log"), m("acacia_log", "Acacia Log"), m("dark_oak_log", "Dark Oak Log"),
      m("mangrove_log", "Mangrove Log"), m("cherry_log", "Cherry Log"), m("pale_oak_log", "Pale Oak Log"),
      m("bamboo_block", "Bamboo Block"), m("stick", "Stick"), m("apple", "Apple"),
      m("oak_sapling", "Oak Sapling"), m("spruce_sapling", "Spruce Sapling"),
      m("birch_sapling", "Birch Sapling"), m("jungle_sapling", "Jungle Sapling"),
      m("acacia_sapling", "Acacia Sapling"), m("dark_oak_sapling", "Dark Oak Sapling"),
      m("cherry_sapling", "Cherry Sapling"), m("pale_oak_sapling", "Pale Oak Sapling"),
      m("mangrove_propagule", "Mangrove Propagule"),
    ],
  },
  {
    id: "harvest", label: "Harvest", color: "gold", icon: "wheat",
    materials: [
      m("wheat", "Wheat"), m("wheat_seeds", "Wheat Seeds"), m("carrot", "Carrot"),
      m("potato", "Potato"), m("poisonous_potato", "Poisonous Potato"), m("beetroot", "Beetroot"),
      m("beetroot_seeds", "Beetroot Seeds"), m("sugar_cane", "Sugar Cane"),
      m("melon_slice", "Melon Slice"), m("pumpkin", "Pumpkin"), m("cocoa_beans", "Cocoa Beans"),
      m("sweet_berries", "Sweet Berries"), m("kelp", "Kelp"), m("bamboo", "Bamboo"),
      m("cactus", "Cactus"), m("egg", "Egg"),
    ],
  },
  {
    id: "mobs", icon: "bone", label: "Mob Drops", color: "red", icon: "bone", unlock: "mobs",
    materials: [
      m("rotten_flesh", "Rotten Flesh"), m("bone", "Bone"), m("bone_meal", "Bone Meal"),
      m("string", "String"), m("gunpowder", "Gunpowder"), m("spider_eye", "Spider Eye"),
      m("arrow", "Arrow"), m("slime_ball", "Slime Ball"), m("leather", "Leather"),
      m("feather", "Feather"), m("ender_pearl", "Ender Pearl"), m("ink_sac", "Ink Sac"),
      m("phantom_membrane", "Phantom Membrane"), m("rabbit_hide", "Rabbit Hide"),
    ],
  },
  {
    id: "nether", icon: "blaze_rod", label: "Nether & End", color: "dark_purple", icon: "blaze_rod", unlock: "nether",
    materials: [
      m("basalt", "Basalt"), m("blackstone", "Blackstone"), m("soul_sand", "Soul Sand"),
      m("soul_soil", "Soul Soil"), m("quartz", "Nether Quartz"), m("glowstone_dust", "Glowstone Dust"),
      m("magma_cream", "Magma Cream"), m("blaze_rod", "Blaze Rod"), m("nether_wart", "Nether Wart"),
      m("crimson_stem", "Crimson Stem"), m("warped_stem", "Warped Stem"),
      m("crying_obsidian", "Crying Obsidian"), m("end_stone", "End Stone"),
      m("chorus_fruit", "Chorus Fruit"),
    ],
  },
];

export type Cost = { item: string; label: string; count: number };
export type Upgrade = {
  id: string;
  label: string;
  /** Item drawn next to the upgrade in the menus. */
  icon: string;
  description: string;
  costs: Cost[];
};

/** Item drawn next to the capacity upgrade. */
export const CAPACITY_ICON = "barrel";
/** Item drawn next to the sack itself in the menus. */
export const VAULT_ICON = "shulker_box";
export const SACK_ICON = "bundle";

const c = (item: string, label: string, count: number): Cost => ({ item, label, count });

/** Capacity per material at tier 1 (one chest); each tier multiplies it by TIER_FACTOR. */
export const BASE_CAPACITY = 1728;
export const TIER_FACTOR = 4;
/** 1728 x 4^10 = 1,811,939,328 still fits a scoreboard (2^31 - 1); tier 12 would not. */
export const MAX_TIER = 11;
/** Going to tier 2 costs this once. */
export const TIER2_COST: Cost[] = [c("iron_ingot", "Iron Ingot", 32), c("redstone", "Redstone", 8)];
/** Going to tier n >= 3 costs this times (n - 2). */
export const TIER3_COST: Cost[] = [
  c("iron_ingot", "Iron Ingot", 64), c("gold_ingot", "Gold Ingot", 16), c("diamond", "Diamond", 4),
];

/** One-time unlocks, bought in the Upgrades menu. Costs come from the sack first, then the inventory. */
export const UPGRADES: Upgrade[] = [
  {
    id: "magnet", icon: "ender_pearl", label: "Magnet",
    description: "Drops within 6 blocks fly to you. Items a player threw stay where they are.",
    costs: [c("ender_pearl", "Ender Pearl", 16), c("redstone", "Redstone", 32)],
  },
  {
    id: "smelter", icon: "furnace", label: "Smelter",
    description: "Raw iron, gold and copper are banked as ingots, for 1 coal or charcoal per 8.",
    costs: [c("iron_ingot", "Iron Ingot", 5), c("smooth_stone", "Smooth Stone", 3), c("furnace", "Furnace", 1)],
  },
  {
    id: "mobs", icon: "bone", label: "Mob Drops page",
    description: "Collects bones, string, gunpowder, pearls and the other common drops.",
    costs: [c("bone", "Bone", 32), c("string", "String", 32)],
  },
  {
    id: "nether", icon: "blaze_rod", label: "Nether & End page",
    description: "Collects basalt, blackstone, quartz, blaze rods, end stone and more.",
    costs: [c("blaze_rod", "Blaze Rod", 8)],
  },
];

/** What the Smelter turns into what. Both sides are materials. */
export const SMELTS = [
  { raw: "raw_iron", ingot: "iron_ingot" },
  { raw: "raw_gold", ingot: "gold_ingot" },
  { raw: "raw_copper", ingot: "copper_ingot" },
];
/** Fuel the Smelter burns, each piece smelting 8. Both are materials. */
export const FUELS = ["coal", "charcoal"];

/** A material held in a hand keeps this many in the inventory; the rest is banked. */
export const HELD_RESERVE = 64;
/** Below this many in the inventory, a held material is refilled from the sack. */
export const REFILL_BELOW = 16;
export const WITHDRAW_AMOUNTS = [1, 16, 64] as const;
export const MAGNET_RADIUS = 6;
/** Ticks between the refill and magnet checks: a held stack refills, and items fly in, within 0.2 s. */
export const HANDS_TICKS = 4;

export const NS = "sacks";

/** Themed sacks of v1. Their owners move to tier 2 (their old capacity) and get the universal sack. */
export const V1_SACKS = ["mining", "earth", "forest", "harvest"];

export const ALL = PAGES.flatMap((page) => page.materials.map((mat) => ({ page, mat })));

// ------------------------------------------------------------------- vault --

/**
 * Vault groups: every item that is not a material, sorted into the first group whose rule
 * matches. The sack does not collect these on pickup; Store inventory and Import fill them.
 * Building blocks come first, split by kind.
 */
export type VaultGroup = {
  id: string;
  label: string;
  color: string;
  /** Item drawn for the group. */
  icon: string;
  /** Group of groups shown as a heading in the Vault menu. */
  section: "Building" | "Everything else";
  match: (item: string, tags: string[]) => boolean;
};

const has = (tags: string[], ...wanted: string[]) => wanted.some((t) => tags.includes(t));
const named = (item: string, pattern: RegExp) => pattern.test(item);

export const VAULT_GROUPS: VaultGroup[] = [
  {
    id: "v_colour", label: "Colors", color: "light_purple", icon: "white_wool", section: "Building",
    match: (i, t) => has(t, "wool", "wool_carpets", "terracotta", "beds", "candles", "banners", "dyes", "concrete", "concrete_powders", "glazed_terracotta", "shulker_boxes")
      || named(i, /(stained_glass|concrete|glazed_terracotta|_dye$|shulker_box$|wool|cushion)/),
  },
  {
    id: "v_wood", label: "Wood", color: "gold", icon: "oak_planks", section: "Building",
    match: (i, t) => has(t, "planks", "logs", "wooden_slabs", "wooden_stairs", "wooden_fences", "fence_gates", "wooden_doors", "wooden_trapdoors", "signs", "hanging_signs", "wooden_buttons", "wooden_pressure_plates", "boats", "chest_boats", "bamboo_blocks", "wooden_shelves")
      || named(i, /(bamboo|_wood$|_hyphae$|_stem$|^stripped_)/),
  },
  {
    id: "v_bricks", label: "Bricks & Tiles", color: "red", icon: "stone_bricks", section: "Building",
    match: (i) => named(i, /(brick|tile|^chiseled_)/),
  },
  {
    id: "v_stone", label: "Stone", color: "gray", icon: "polished_andesite", section: "Building",
    match: (i) => named(i, /(_ore$|^(iron|gold|diamond|emerald|lapis|coal|netherite|raw_iron|raw_gold|raw_copper)_block$|stone|cobble|deepslate|andesite|diorite|granite|tuff|calcite|basalt|blackstone|purpur|quartz|prismarine|sandstone|^polished_|^smooth_|^cut_|^mossy_|obsidian|cinnabar|resin|copper|magma|mud|packed_ice|^ice$|blue_ice|snow_block|clay$|amethyst_block)/),
  },
  {
    id: "v_glass", label: "Glass & Light", color: "aqua", icon: "glass", section: "Building",
    match: (i) => named(i, /(^glass$|^glass_pane$|^tinted_glass$|torch|lantern|end_rod|glowstone|sea_lantern|shroomlight|froglight|candle|campfire|light$)/),
  },
  {
    id: "v_nature", label: "Nature", color: "green", icon: "fern", section: "Everything else",
    match: (i, t) => has(t, "flowers", "saplings", "leaves", "small_flowers")
      || named(i, /(grass|fern|moss|vine|mushroom|coral|seagrass|kelp|lily|azalea|dripleaf|roots|nylium|wart|sponge|bush|petals|litter|pumpkin|melon|hay_block|honeycomb|leaves|sapling|propagule|spore|hanging_moss|sculk|dirt|podzol|mycelium|sand$|gravel|cactus|bamboo|seeds|egg$)/),
  },
  {
    id: "v_redstone", label: "Redstone & Rails", color: "red", icon: "redstone", section: "Everything else",
    match: (i, t) => has(t, "rails", "buttons")
      || named(i, /(redstone|piston|observer|hopper|repeater|comparator|dispenser|dropper|lever|pressure_plate|daylight|target|tripwire|note_block|minecart|crafter|sculk_sensor|lightning_rod|^tnt|slime_block|honey_block|trapped_chest|copper_bulb|rail)/),
  },
  {
    id: "v_utility", label: "Workstations & Storage", color: "yellow", icon: "crafting_table", section: "Everything else",
    match: (i) => named(i, /(chest|barrel|furnace|smoker|crafting_table|ladder|scaffolding|flower_pot|bookshelf|anvil|bell|cauldron|composter|lectern|loom|smithing_table|stonecutter|grindstone|cartography|fletching|brewing|enchanting|beacon|conduit|lodestone|respawn|chain|bars|item_frame|painting|armor_stand|bundle|shelf|pot$|jukebox|book|paper|map|name_tag|lead$)/),
  },
  {
    id: "v_gear", label: "Tools & Combat", color: "dark_aqua", icon: "iron_sword", section: "Everything else",
    match: (i, t) => has(t, "swords", "axes", "pickaxes", "shovels", "hoes", "head_armor", "chest_armor", "leg_armor", "foot_armor", "arrows")
      || named(i, /(bow$|crossbow|arrow|shield|trident|fishing_rod|shears|flint_and_steel|firework|elytra|spyglass|brush|compass|clock|bucket|saddle|horse_armor|totem|mace|spear|harness|carrot_on_a_stick|warped_fungus_on_a_stick)/),
  },
  {
    id: "v_food", label: "Food & Potions", color: "gold", icon: "bread", section: "Everything else",
    match: (i) => named(i, /(cooked_|bread|cake|pie$|stew|soup|apple|carrot|potato|beef|porkchop|chicken|mutton|rabbit|cod|salmon|cookie|berries|melon_slice|honey_bottle|dried_kelp|tropical_fish|pufferfish|beetroot|chorus_fruit|potion|bottle|sugar|egg|milk|wheat)/),
  },
  { id: "v_misc", label: "Everything else", color: "white", icon: "bundle", section: "Everything else", match: () => true },
];

/**
 * Items the sack stores as another item. A dyed shulker box is banked, imported and counted as a
 * plain one (dye it again to get the colour back).
 */
export const ALIASES: Record<string, string> = Object.fromEntries(
  ["white", "light_gray", "gray", "black", "brown", "red", "orange", "yellow", "lime", "green", "cyan",
    "light_blue", "blue", "purple", "magenta", "pink"].map((c) => [`${c}_shulker_box`, "shulker_box"]),
);
