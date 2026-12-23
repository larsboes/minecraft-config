/**
 * Data for the village_life pack. Every number a player feels lives here.
 */

// ------------------------------------------------------------------ detection --

/** Villagers with a home (a claimed bed) within this many blocks of a player start a village. */
export const SCAN_RADIUS = 48;

/** Homes within this many blocks (x and z) of the home nearest the player form one village. */
export const CLUSTER = 48;

/** Homed villagers needed before the pack offers a bell. */
export const MIN_VILLAGERS = 3;

/**
 * Villagers with one of these tags are guards, not residents: they do not count as villagers,
 * workers or homes. The panel shows them apart. `guard_villagers:guard` is the Guard Villagers
 * mod's tag (docs/setup.md, Mods).
 */
export const GUARD_TAGS = ["guard_villagers:guard"];

/**
 * A villager more than `depth` blocks below the surface here and `around` blocks to each side is
 * underground, such as in an iron farm, and belongs to no village. The four sides keep a tall house in.
 */
export const BURIED = { depth: 10, around: 16 } as const;

/** The village reaches this far past its outermost home. The radius scales with the houses. */
export const MARGIN = 16;
export const MIN_RADIUS = 24;
export const MAX_RADIUS = 128;
/** The radius is rounded up to a multiple of this. */
export const RADIUS_STEP = 4;

/** No new village is offered within this many blocks of an existing village's edge. */
export const KEEP_APART = 32;

/** "Show border": how long the ring stays, and its pillars. 72 are 11 blocks apart at MAX_RADIUS. */
export const BORDER_SECONDS = 30;
export const BORDER_PILLARS = 72;

/** Ticks between two detection passes. */
export const DETECT_EVERY = 40;

/** A proposal (glowing preview and dialog) expires after this many detection passes. */
export const PROPOSAL_PASSES = 45;

/** "Not now" keeps the pack quiet around that spot for this many in-game days. */
export const SNOOZE_DAYS = 1;

// ------------------------------------------------------------- bell placement --

/** Candidate spots within this many blocks (x and z) of the middle of the homes. */
export const SITE_SEARCH = 12;

/** Score per path block in the ring around the footprint: the bell stands by a path. */
export const PATH_BONUS = 4;
/** Score lost per blocked block in the ring at head height: the bell stands in the open. */
export const CROWD_PENALTY = 2;
/** Score lost per water block in the ring. */
export const WATER_PENALTY = 3;
/** Score lost per block of distance from the middle of the homes. */
export const DISTANCE_PENALTY = 2;

/** Blocks the bell post may stand on. */
export const GROUND = [
  "grass_block", "dirt", "coarse_dirt", "rooted_dirt", "podzol", "mycelium", "moss_block", "mud",
  "sand", "red_sand", "snow_block", "stone", "andesite", "diorite", "granite", "tuff", "calcite",
  "deepslate", "cobbled_deepslate",
];

/** Built paths and plazas. The post may stand on them, and they raise a spot's score. */
export const PATHS = [
  "gravel", "dirt_path", "cobblestone", "mossy_cobblestone", "stone_bricks", "mossy_stone_bricks",
  "cracked_stone_bricks", "polished_andesite", "polished_diorite", "polished_granite", "smooth_stone",
  "bricks", "mud_bricks", "packed_mud", "polished_deepslate", "deepslate_bricks", "deepslate_tiles",
  "polished_tuff", "tuff_bricks",
];

/** Blocks the post may replace: air and plants that grow back. Nothing a player placed. */
export const CLEAR = ["air", "cave_air", "short_grass", "tall_grass", "fern", "large_fern", "snow"];

export interface PostBlock {
  /** Offset from the spot: the first free block above the ground at the middle of the footprint. */
  at: [number, number, number];
  id: string;
  properties?: Record<string, string>;
}

/** The storehouse barrel's offset in every post: under the back of the roof. */
export const STOREHOUSE_AT: [number, number, number] = [0, 0, 1];

/**
 * A bell post: two posts carry a beam under a small gable roof; the bell hangs from the beam, two
 * lanterns light the front, and a barrel under the back of the roof is the village storehouse.
 * Every style has this shape, so the footprint (the box the blocks span) is the same for all.
 */
const post = (log: string, beam: string, stairs: string, slab: string): PostBlock[] => [
  ...[-1, 1].flatMap((x) => [0, 1, 2].map((y): PostBlock => ({ at: [x, y, 0], id: log, properties: { axis: "y" } }))),
  ...[-1, 0, 1].map((x): PostBlock => ({ at: [x, 3, 0], id: beam, properties: { axis: "x" } })),
  ...[-1, 0, 1].map((x): PostBlock => ({ at: [x, 3, -1], id: stairs, properties: { facing: "south", half: "bottom", shape: "straight", waterlogged: "false" } })),
  ...[-1, 0, 1].map((x): PostBlock => ({ at: [x, 3, 1], id: stairs, properties: { facing: "north", half: "bottom", shape: "straight", waterlogged: "false" } })),
  ...[-1, 0, 1].map((x): PostBlock => ({ at: [x, 4, 0], id: slab, properties: { type: "bottom", waterlogged: "false" } })),
  { at: [0, 2, 0], id: "bell", properties: { attachment: "ceiling", facing: "north", powered: "false" } },
  ...[-1, 1].map((x): PostBlock => ({ at: [x, 2, -1], id: "lantern", properties: { hanging: "true", waterlogged: "false" } })),
  { at: STOREHOUSE_AT, id: "barrel", properties: { facing: "up", open: "false" } },
];

/** The decor perk: banners on the front of the posts and lanterns at the back. Placed only into clear air. */
const decor = (banner: string): PostBlock[] => [
  ...[-1, 1].map((x): PostBlock => ({ at: [x, 1, -1], id: `${banner}_wall_banner`, properties: { facing: "north" } })),
  ...[-1, 1].map((x): PostBlock => ({ at: [x, 2, 1], id: "lantern", properties: { hanging: "true", waterlogged: "false" } })),
];

/** Blocks a builder places, of one wood: they vote for that wood's post. Plain logs are left out, because trees have them. */
const woodWork = (wood: string) =>
  ["planks", "stairs", "slab", "fence", "fence_gate", "door", "trapdoor"].map((s) => `${wood}_${s}`)
    .concat([`stripped_${wood}_log`, `stripped_${wood}_wood`]);

export interface PostStyle {
  id: string;
  /** How the offer names the post. */
  label: string;
  /** Blocks near the spot that vote for this style: the build's wood and stone. */
  match: string[];
  blocks: PostBlock[];
  /** Added by the decor perk. */
  decor: PostBlock[];
}

/**
 * The bell post takes the style whose blocks are most common around the spot (`STYLE_SAMPLE`).
 * The first style is the default when nothing votes.
 */
export const POST_STYLES: PostStyle[] = [
  {
    id: "spruce", label: "a spruce bell post with a deepslate-tile roof",
    match: [...woodWork("spruce"), "deepslate_tiles", "deepslate_tile_stairs", "deepslate_tile_slab", "deepslate_bricks"],
    blocks: post("spruce_log", "stripped_spruce_log", "deepslate_tile_stairs", "deepslate_tile_slab"),
    decor: decor("red"),
  },
  {
    id: "oak", label: "an oak bell post with a cobblestone roof",
    match: [...woodWork("oak"), "cobblestone", "cobblestone_stairs", "cobblestone_slab", "mossy_cobblestone"],
    blocks: post("oak_log", "stripped_oak_log", "cobblestone_stairs", "cobblestone_slab"),
    decor: decor("yellow"),
  },
  {
    id: "dark_oak", label: "a dark oak bell post with a stone-brick roof",
    match: [...woodWork("dark_oak"), "stone_bricks", "stone_brick_stairs", "stone_brick_slab", "mossy_stone_bricks"],
    blocks: post("dark_oak_log", "stripped_dark_oak_log", "stone_brick_stairs", "stone_brick_slab"),
    decor: decor("blue"),
  },
];

/** Where the style vote looks: every `step` blocks within `reach` (x and z) and `below`..`above` (y) of the spot. */
export const STYLE_SAMPLE = { reach: 12, step: 3, below: -2, above: 10 };

// ----------------------------------------------------------------- storehouse --

/** A chest or barrel this close to the bell (x and z; y from -1 to +3) is a village storehouse. */
export const STOREHOUSE_REACH = 3;
export const STOREHOUSE_BLOCKS = ["barrel", "chest", "trapped_chest"];
/** Max storehouse containers marked around one bell (up to 6 × 27 = 162 slots). */
export const STOREHOUSE_MAX_CONTAINERS = 6;
/** Slots of one storehouse block. A roll goes in only while a slot is free; the rest drops at the player's feet. */
export const STOREHOUSE_SLOTS = 27;

/** Height of the village sign above the spot. */
export const SIGN_HEIGHT = 5.4;

// ----------------------------------------------------------------- the economy --

/** Loot rolls per profession per bell ring, at most. Bounds the work of one ring. */
export const MAX_ROLLS_PER_PROFESSION = 96;

/** In-game days between a delivered request and the next one. */
export const REQUEST_GAP_DAYS = 1;

/** In-game days between two wandering trader visits, from the level that unlocks them. */
export const TRADER_GAP_DAYS = 5;

/** In-game days between two iron golems the golem perk sends. */
export const GOLEM_GAP_DAYS = 1;

/**
 * A perk holds from the level that lists it on. `short` is its name in a list, `text` the
 * sentence the level-up message and the panel show.
 * - trader: a wandering trader comes to the bell every TRADER_GAP_DAYS.
 * - golem: when no iron golem is within the village, one comes to the bell (GOLEM_GAP_DAYS).
 * - effect: players inside the village have this effect, renewed every detection pass.
 * - decor: the bell post gets its style's decor, only where the air is clear (built posts only).
 */
export type Perk = { short: string; text: string } & (
  | { kind: "trader" }
  | { kind: "golem" }
  | { kind: "effect"; effect: string; amplifier: number }
  | { kind: "decor" }
);

export interface Level {
  label: string;
  /** Villagers within the village radius needed for this level. */
  villagers: number;
  /** Requests delivered needed for this level. */
  requests: number;
  /** Loot rolls per working villager per day. */
  perDay: number;
  /** Days of work that pile up between visits, at most. */
  maxDays: number;
  /** New perks from this level on. */
  perks: Perk[];
  /** What the level-up message tells the player, before the perks. */
  unlock: string;
}

/** Index + 1 is the level. Each level must need at least what the one before needs. Every level-up sets off fireworks at the bell. */
export const LEVELS: Level[] = [
  { label: "Hamlet", villagers: MIN_VILLAGERS, requests: 0, perDay: 1, maxDays: 2, perks: [], unlock: "Its villagers work for you: ring the bell to collect." },
  {
    label: "Village", villagers: 6, requests: 1, perDay: 1, maxDays: 4, unlock: "Up to 4 days of work now wait for you.",
    perks: [{ kind: "golem", short: "iron golem", text: "An iron golem comes to the bell when none guards the village." }],
  },
  {
    label: "Town", villagers: 10, requests: 3, perDay: 2, maxDays: 5, unlock: "Twice the goods.",
    perks: [
      { kind: "trader", short: "traders", text: `A wandering trader visits every ${TRADER_GAP_DAYS} days.` },
      { kind: "effect", effect: "hero_of_the_village", amplifier: 0, short: "Hero of the Village", text: "Inside the village you are its hero: villagers trade for less." },
    ],
  },
  {
    label: "Market Town", villagers: 16, requests: 6, perDay: 3, maxDays: 7, unlock: "Three times the goods, and a week of work waits for you.",
    perks: [{ kind: "decor", short: "banners", text: "Banners and more lanterns dress the bell post." }],
  },
  {
    label: "Chartered City", villagers: 22, requests: 10, perDay: 4, maxDays: 10, unlock: "Four times the goods, and 10 days of work wait for you.",
    perks: [],
  },
  {
    label: "Grand Haven", villagers: 28, requests: 15, perDay: 5, maxDays: 14, unlock: "Peak output: five times the goods, and two weeks of work wait for you.",
    perks: [],
  },
];

export interface Good {
  item: string;
  weight: number;
  min: number;
  max: number;
  /** Extra loot modifier, such as an enchantment for a book. */
  modifier?: Record<string, unknown>;
}

export interface Profession {
  /** The vanilla profession id without its namespace. */
  id: string;
  /** The job's name in the village panel. */
  label: string;
  /** The item drawn next to the job in the panel. */
  icon: string;
  /** What the job does in this pack. */
  work: string;
  goods: Good[];
}

const g = (item: string, weight: number, min = 1, max = min, modifier?: Record<string, unknown>): Good =>
  ({ item, weight, min, max, modifier });

/** One loot roll per working villager per day. Weights are relative within a profession. */
export const PROFESSIONS: Profession[] = [
  { id: "farmer", label: "Farmer", icon: "wheat", work: "farms", goods: [g("wheat", 4, 4, 8), g("carrot", 3, 3, 6), g("potato", 3, 3, 6), g("beetroot", 2, 2, 5), g("bread", 2, 1, 3), g("pumpkin", 1, 1, 2), g("melon_slice", 1, 4, 8), g("egg", 1, 1, 2), g("sugar_cane", 2, 3, 8), g("cactus", 2, 2, 6), g("bamboo", 2, 4, 12), g("moss_block", 2, 2, 6), g("bone_meal", 2, 3, 8), g("kelp", 1, 4, 10), g("sweet_berries", 1, 3, 6)] },
  { id: "fisherman", label: "Fisherman", icon: "cod", work: "fishes", goods: [g("cod", 6, 2, 4), g("salmon", 4, 1, 3), g("tropical_fish", 1), g("pufferfish", 1), g("ink_sac", 2, 2, 5), g("glow_ink_sac", 1, 1, 3), g("kelp", 2, 3, 8), g("prismarine_shard", 2, 2, 5), g("prismarine_crystals", 1, 1, 4), g("nautilus_shell", 1)] },
  { id: "shepherd", label: "Shepherd", icon: "white_wool", work: "keeps sheep", goods: [g("white_wool", 5, 2, 6), g("light_gray_wool", 2, 2, 5), g("brown_wool", 1, 2, 4), g("mutton", 2, 1, 3), g("string", 3, 2, 6), g("white_carpet", 2, 2, 6)] },
  { id: "butcher", label: "Butcher", icon: "cooked_beef", work: "keeps livestock", goods: [g("cooked_beef", 3, 2, 3), g("cooked_porkchop", 3, 2, 3), g("cooked_chicken", 2, 2, 3), g("leather", 3, 2, 4), g("feather", 2, 2, 5)] },
  { id: "leatherworker", label: "Leatherworker", icon: "leather", work: "tans hides", goods: [g("leather", 5, 2, 5), g("rabbit_hide", 2, 2, 4), g("green_dye", 1, 2, 4)] },
  { id: "toolsmith", label: "Toolsmith", icon: "iron_pickaxe", work: "mines", goods: [g("coal", 6, 3, 6), g("charcoal", 4, 3, 6), g("raw_iron", 7, 3, 6), g("raw_copper", 6, 4, 8), g("raw_gold", 3, 2, 4), g("flint", 3, 2, 4), g("redstone", 4, 3, 8), g("lapis_lazuli", 3, 3, 6), g("diamond", 1, 1, 2)] },
  { id: "armorer", label: "Armorer", icon: "iron_ingot", work: "smelts", goods: [g("iron_ingot", 7, 2, 5), g("copper_ingot", 5, 3, 6), g("gold_ingot", 4, 1, 3), g("iron_nugget", 3, 6, 12), g("gold_nugget", 2, 4, 10), g("coal", 2, 2, 4)] },
  { id: "weaponsmith", label: "Weaponsmith", icon: "iron_sword", work: "hunts monsters", goods: [g("bone", 4, 2, 6), g("string", 4, 2, 6), g("gunpowder", 4, 2, 5), g("rotten_flesh", 2, 2, 5), g("arrow", 3, 3, 6), g("spider_eye", 1, 1, 2), g("slime_ball", 3, 2, 4), g("ender_pearl", 2, 1, 2), g("phantom_membrane", 1, 1, 2)] },
  { id: "fletcher", label: "Fletcher", icon: "arrow", work: "makes wood & arrows", goods: [g("arrow", 4, 3, 8), g("stick", 3, 4, 10), g("feather", 2, 2, 5), g("flint", 2, 2, 4), g("oak_log", 4, 4, 8), g("spruce_log", 3, 4, 8), g("birch_log", 2, 4, 8), g("dark_oak_log", 2, 4, 8)] },
  { id: "cleric", label: "Cleric", icon: "experience_bottle", work: "brews", goods: [g("redstone", 3, 2, 5), g("glowstone_dust", 3, 2, 5), g("quartz", 3, 2, 6), g("nether_wart", 2, 2, 4), g("magma_cream", 2, 1, 3), g("blaze_rod", 1, 1, 2), g("ghast_tear", 1), g("glass_bottle", 2, 2, 4), g("experience_bottle", 4, 2, 4), g("lapis_lazuli", 2, 2, 4)] },
  { id: "librarian", label: "Librarian", icon: "book", work: "writes", goods: [g("paper", 5, 4, 10), g("book", 3, 1, 2), g("experience_bottle", 2, 1, 3), g("book", 1, 1, 1, { type: "minecraft:enchant_randomly" })] },
  { id: "cartographer", label: "Cartographer", icon: "map", work: "draws maps", goods: [g("paper", 4, 4, 8), g("glass_pane", 2, 3, 6), g("map", 1), g("compass", 1)] },
  { id: "mason", label: "Mason", icon: "stone_bricks", work: "quarries & cuts stone", goods: [g("stone_bricks", 4, 6, 12), g("cobblestone", 4, 8, 16), g("sand", 5, 6, 12), g("red_sand", 2, 4, 10), g("gravel", 4, 6, 12), g("clay_ball", 4, 4, 10), g("glass", 3, 4, 8), g("brick", 3, 3, 6), g("terracotta", 2, 4, 8), g("tuff", 2, 4, 10), g("calcite", 2, 4, 8)] },
];

export interface Request {
  /** An item id without namespace, or a tag as `#minecraft:logs`. */
  item: string;
  count: number;
  /** The item drawn next to the request in the panel. */
  icon: string;
  /** What the player reads, with the count. */
  label: string;
  why: string;
  emeralds: number;
}

/** Optional deliveries. Delivering one counts toward the next level. */
export const REQUESTS: Request[] = [
  { item: "bread", count: 16, icon: "bread", label: "16 Bread", why: "for the harvest festival", emeralds: 6 },
  { item: "torch", count: 32, icon: "torch", label: "32 Torches", why: "for the dark lanes", emeralds: 4 },
  { item: "#minecraft:beds", count: 2, icon: "red_bed", label: "2 Beds", why: "for newcomers", emeralds: 6 },
  { item: "iron_ingot", count: 8, icon: "iron_ingot", label: "8 Iron Ingots", why: "for the smith", emeralds: 8 },
  { item: "#minecraft:logs", count: 32, icon: "oak_log", label: "32 Logs", why: "for a new roof", emeralds: 6 },
  { item: "cooked_cod", count: 8, icon: "cooked_cod", label: "8 Cooked Cod", why: "for supper", emeralds: 4 },
  { item: "#minecraft:small_flowers", count: 8, icon: "poppy", label: "8 Flowers", why: "for the square", emeralds: 4 },
  { item: "lantern", count: 4, icon: "lantern", label: "4 Lanterns", why: "for the well", emeralds: 6 },
  { item: "hay_block", count: 6, icon: "hay_block", label: "6 Hay Bales", why: "for the animals", emeralds: 5 },
  { item: "glass_pane", count: 16, icon: "glass_pane", label: "16 Glass Panes", why: "for new windows", emeralds: 5 },
  { item: "book", count: 3, icon: "book", label: "3 Books", why: "for the library", emeralds: 6 },
  { item: "cake", count: 1, icon: "cake", label: "A Cake", why: "for a wedding", emeralds: 8 },
  { item: "copper_ingot", count: 16, icon: "copper_ingot", label: "16 Copper Ingots", why: "for roofs and pipes", emeralds: 6 },
  { item: "sand", count: 32, icon: "sand", label: "32 Sand", why: "for glassmaking", emeralds: 5 },
  { item: "moss_block", count: 16, icon: "moss_block", label: "16 Moss Blocks", why: "for the greenhouse", emeralds: 6 },
  { item: "clay_ball", count: 24, icon: "clay_ball", label: "24 Clay Balls", why: "for brick kilns", emeralds: 6 },
  { item: "bamboo", count: 32, icon: "bamboo", label: "32 Bamboo", why: "for scaffolding", emeralds: 5 },
  { item: "cactus", count: 16, icon: "cactus", label: "16 Cactus", why: "for green dye vats", emeralds: 6 },
];

/** A new village takes one of these names. */
export const NAMES = [
  "Ashford", "Brambleby", "Cinderwick", "Dunmere", "Elderbrook", "Fernhollow", "Glimmerdale",
  "Hazelmoor", "Ivywell", "Juniper Hill", "Kettleby", "Larkspur", "Millbrook", "Nettlecombe",
  "Oakhaven", "Pebblestead", "Quillmere", "Rosewater", "Stonebridge", "Thistledown",
  "Umberfield", "Willowmere", "Yarrowby", "Zephyr Cove",
];

// ----------------------------------------------------------------- trade board --

/** Days between rotating Trade Board refreshes. */
export const TRADE_REFRESH_DAYS = 3;

export interface TradeOffer {
  id: string;
  minLevel: number;
  giveItem: string;
  giveCount: number;
  giveLabel: string;
  getItem: string;
  getCount: number;
  getLabel: string;
}

/**
 * Extra rotating barter contracts shown in the village Trade Board (extending normal
 * villager trades without touching existing villagers).
 */
export const TRADES: TradeOffer[] = [
  { id: "wheat_bone", minLevel: 1, giveItem: "wheat", giveCount: 16, giveLabel: "16 Wheat", getItem: "bone_meal", getCount: 8, getLabel: "8 Bone Meal" },
  { id: "cobble_sand", minLevel: 1, giveItem: "cobblestone", giveCount: 24, giveLabel: "24 Cobblestone", getItem: "sand", getCount: 12, getLabel: "12 Sand" },
  { id: "log_charcoal", minLevel: 1, giveItem: "oak_log", giveCount: 16, giveLabel: "16 Oak Logs", getItem: "charcoal", getCount: 16, getLabel: "16 Charcoal" },
  { id: "iron_em", minLevel: 2, giveItem: "iron_ingot", giveCount: 8, giveLabel: "8 Iron Ingots", getItem: "emerald", getCount: 4, getLabel: "4 Emeralds" },
  { id: "copper_redstone", minLevel: 2, giveItem: "copper_ingot", giveCount: 12, giveLabel: "12 Copper Ingots", getItem: "redstone", getCount: 16, getLabel: "16 Redstone" },
  { id: "em_cactus", minLevel: 2, giveItem: "emerald", giveCount: 4, giveLabel: "4 Emeralds", getItem: "cactus", getCount: 16, getLabel: "16 Cactus" },
  { id: "em_moss", minLevel: 2, giveItem: "emerald", giveCount: 6, giveLabel: "6 Emeralds", getItem: "moss_block", getCount: 16, getLabel: "16 Moss Blocks" },
  { id: "em_bamboo", minLevel: 3, giveItem: "emerald", giveCount: 4, giveLabel: "4 Emeralds", getItem: "bamboo", getCount: 32, getLabel: "32 Bamboo" },
  { id: "em_slime", minLevel: 3, giveItem: "emerald", giveCount: 8, giveLabel: "8 Emeralds", getItem: "slime_ball", getCount: 8, getLabel: "8 Slime Balls" },
  { id: "em_pearl", minLevel: 4, giveItem: "emerald", giveCount: 8, giveLabel: "8 Emeralds", getItem: "ender_pearl", getCount: 4, getLabel: "4 Ender Pearls" },
  { id: "em_blaze", minLevel: 5, giveItem: "emerald", giveCount: 12, giveLabel: "12 Emeralds", getItem: "blaze_rod", getCount: 2, getLabel: "2 Blaze Rods" },
  { id: "em_shulker", minLevel: 6, giveItem: "emerald", giveCount: 24, giveLabel: "24 Emeralds", getItem: "shulker_shell", getCount: 1, getLabel: "1 Shulker Shell" },
];
