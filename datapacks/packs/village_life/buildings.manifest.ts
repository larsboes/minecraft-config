/**
 * Declarative self-building village structures for village_life.
 *
 * Each building has 4 construction stages (0: foundation, 1: frame, 2: walls/roof,
 * 3: furnishing + workstation/storage). Placed blocks use the village's style palette
 * (spruce/deepslate, oak/cobblestone, dark_oak/stone_bricks) when marked as `log`,
 * `planks`, `slab`, `stairs`, or `stone`.
 */

export type PaletteSlot = "log" | "planks" | "slab" | "stairs" | "stone";

export interface BuildBlock {
  at: [number, number, number];
  /** Either a palette slot or a vanilla block id without namespace. */
  id: string;
  properties?: Record<string, string>;
}

export interface Building {
  id: string;
  label: string;
  icon: string;
  minLevel: number;
  passiveDaysPerStage: number;
  /** Material cost to boost 1 stage immediately from the Buildings menu. */
  supply: { item: string; count: number; label: string };
  /** Short description shown in the Buildings dialog. */
  effect: string;
  /** Footprints checked relative to anchor (0,0,0) before previewing. */
  footprint: [number, number];
  /** 4 stages of blocks. */
  stages: [BuildBlock[], BuildBlock[], BuildBlock[], BuildBlock[]];
}

export const BUILDING_PALETTES: Array<Record<PaletteSlot, string>> = [
  { log: "spruce_log", planks: "spruce_planks", slab: "deepslate_tile_slab", stairs: "deepslate_tile_stairs", stone: "deepslate_tiles" },
  { log: "oak_log", planks: "oak_planks", slab: "cobblestone_slab", stairs: "cobblestone_stairs", stone: "cobblestone" },
  { log: "dark_oak_log", planks: "dark_oak_planks", slab: "stone_brick_slab", stairs: "stone_brick_stairs", stone: "stone_bricks" },
];

const rect = (x0: number, z0: number, x1: number, z1: number, y: number, id: string, properties?: Record<string, string>): BuildBlock[] => {
  const out: BuildBlock[] = [];
  for (let x = x0; x <= x1; x++) for (let z = z0; z <= z1; z++) out.push({ at: [x, y, z], id, properties });
  return out;
};

const corners = (x0: number, z0: number, x1: number, z1: number, y0: number, y1: number, id: string): BuildBlock[] => {
  const out: BuildBlock[] = [];
  for (const x of [x0, x1]) for (const z of [z0, z1]) for (let y = y0; y <= y1; y++) {
    out.push({ at: [x, y, z], id, properties: { axis: "y" } });
  }
  return out;
};

const gableRoof = (x0: number, z0: number, x1: number, z1: number, y: number): BuildBlock[] => [
  ...rect(x0, z0, x1, z1, y, "slab", { type: "bottom", waterlogged: "false" }),
  ...rect(x0 + 1, z0 + 1, x1 - 1, z1 - 1, y + 1, "slab", { type: "bottom", waterlogged: "false" }),
];

const wallsOpenFront = (x0: number, z0: number, x1: number, z1: number, y0: number, y1: number, id: string): BuildBlock[] => {
  const out: BuildBlock[] = [];
  for (let y = y0; y <= y1; y++) {
    for (let x = x0; x <= x1; x++) {
      for (let z = z0; z <= z1; z++) {
        const edge = x === x0 || x === x1 || z === z0 || z === z1;
        const corner = (x === x0 || x === x1) && (z === z0 || z === z1);
        const door = z === z0 && x === 0 && y <= y0 + 1;
        if (edge && !corner && !door) out.push({ at: [x, y, z], id });
      }
    }
  }
  return out;
};

const shed = (
  furnish: BuildBlock[],
  wallBlock: string = "planks"
): [BuildBlock[], BuildBlock[], BuildBlock[], BuildBlock[]] => [
  rect(-2, -2, 2, 2, -1, "stone"),
  corners(-2, -2, 2, 2, 0, 2, "log"),
  [...wallsOpenFront(-2, -2, 2, 2, 0, 2, wallBlock), ...gableRoof(-2, -2, 2, 2, 3)],
  furnish,
];

export const BUILDINGS: Building[] = [
  {
    id: "granary",
    label: "Granary",
    icon: "barrel",
    minLevel: 1,
    passiveDaysPerStage: 2,
    supply: { item: "oak_log", count: 16, label: "16 Oak Logs" },
    effect: "Adds 4 barrels and a hay loft for extra storage.",
    footprint: [5, 5],
    stages: shed([
      { at: [-1, 0, 1], id: "barrel", properties: { facing: "up", open: "false" } },
      { at: [0, 0, 1], id: "barrel", properties: { facing: "up", open: "false" } },
      { at: [1, 0, 1], id: "barrel", properties: { facing: "up", open: "false" } },
      { at: [1, 1, 1], id: "barrel", properties: { facing: "up", open: "false" } },
      { at: [-1, 0, 0], id: "hay_block" },
      { at: [0, 2, 0], id: "lantern", properties: { hanging: "true", waterlogged: "false" } },
    ]),
  },
  {
    id: "sawmill",
    label: "Sawmill",
    icon: "oak_log",
    minLevel: 2,
    passiveDaysPerStage: 2,
    supply: { item: "cobblestone", count: 24, label: "24 Cobblestone" },
    effect: "Workyard with stonecutter, log stacks and barrel.",
    footprint: [5, 5],
    stages: shed([
      { at: [-1, 0, 1], id: "stonecutter" },
      { at: [1, 0, 1], id: "barrel", properties: { facing: "up", open: "false" } },
      { at: [0, 0, 1], id: "log", properties: { axis: "x" } },
      { at: [-1, 0, 0], id: "crafting_table" },
      { at: [0, 2, 0], id: "lantern", properties: { hanging: "true", waterlogged: "false" } },
    ]),
  },
  {
    id: "greenhouse",
    label: "Greenhouse",
    icon: "moss_block",
    minLevel: 2,
    passiveDaysPerStage: 2,
    supply: { item: "glass", count: 16, label: "16 Glass" },
    effect: "Glass house with composter, moss, cactus and bamboo.",
    footprint: [5, 5],
    stages: shed(
      [
        { at: [-1, 0, 1], id: "composter" },
        { at: [0, 0, 1], id: "moss_block" },
        { at: [1, 0, 1], id: "sand" },
        { at: [1, 1, 1], id: "cactus" },
        { at: [-1, 0, 0], id: "bamboo" },
        { at: [0, 2, 0], id: "glowstone" },
      ],
      "glass"
    ),
  },
  {
    id: "foundry",
    label: "Foundry",
    icon: "blast_furnace",
    minLevel: 3,
    passiveDaysPerStage: 3,
    supply: { item: "iron_ingot", count: 12, label: "12 Iron Ingots" },
    effect: "Smithy with blast furnace, smithing table and anvil.",
    footprint: [5, 5],
    stages: shed(
      [
        { at: [-1, 0, 1], id: "blast_furnace" },
        { at: [0, 0, 1], id: "smithing_table" },
        { at: [1, 0, 1], id: "anvil" },
        { at: [1, 0, 0], id: "cauldron" },
        { at: [0, 2, 0], id: "lantern", properties: { hanging: "true", waterlogged: "false" } },
      ],
      "stone"
    ),
  },
  {
    id: "quarry",
    label: "Quarry Yard",
    icon: "sand",
    minLevel: 3,
    passiveDaysPerStage: 3,
    supply: { item: "stone_bricks", count: 24, label: "24 Stone Bricks" },
    effect: "Mason yard with grindstone, sand, gravel and clay.",
    footprint: [5, 5],
    stages: shed(
      [
        { at: [-1, 0, 1], id: "stonecutter" },
        { at: [0, 0, 1], id: "sand" },
        { at: [1, 0, 1], id: "gravel" },
        { at: [-1, 0, 0], id: "clay" },
        { at: [1, 0, 0], id: "grindstone" },
        { at: [0, 2, 0], id: "lantern", properties: { hanging: "true", waterlogged: "false" } },
      ],
      "stone"
    ),
  },
  {
    id: "barracks",
    label: "Barracks",
    icon: "iron_sword",
    minLevel: 4,
    passiveDaysPerStage: 3,
    supply: { item: "iron_ingot", count: 16, label: "16 Iron Ingots" },
    effect: "Watch house with 2 beds, fletching table and barrel.",
    footprint: [5, 5],
    stages: shed([
      { at: [-1, 0, 1], id: "red_bed", properties: { facing: "north", part: "foot" } },
      { at: [1, 0, 1], id: "fletching_table" },
      { at: [0, 0, 1], id: "barrel", properties: { facing: "up", open: "false" } },
      { at: [0, 2, 0], id: "lantern", properties: { hanging: "true", waterlogged: "false" } },
    ]),
  },
  {
    id: "alchemist",
    label: "Alchemist Tower",
    icon: "brewing_stand",
    minLevel: 5,
    passiveDaysPerStage: 4,
    supply: { item: "quartz", count: 16, label: "16 Quartz" },
    effect: "Brewing room with stand, lectern, bookshelf and glowstone.",
    footprint: [5, 5],
    stages: shed(
      [
        { at: [-1, 0, 1], id: "brewing_stand" },
        { at: [0, 0, 1], id: "lectern" },
        { at: [1, 0, 1], id: "bookshelf" },
        { at: [1, 1, 1], id: "bookshelf" },
        { at: [0, 2, 0], id: "glowstone" },
      ],
      "stone"
    ),
  },
  {
    id: "harbor",
    label: "Harbor Shed",
    icon: "prismarine_shard",
    minLevel: 5,
    passiveDaysPerStage: 4,
    supply: { item: "prismarine_shard", count: 12, label: "12 Prismarine Shards" },
    effect: "Fisherman shed with barrel, lanterns and prismarine.",
    footprint: [5, 5],
    stages: shed([
      { at: [-1, 0, 1], id: "barrel", properties: { facing: "up", open: "false" } },
      { at: [0, 0, 1], id: "prismarine" },
      { at: [1, 0, 1], id: "barrel", properties: { facing: "up", open: "false" } },
      { at: [0, 2, 0], id: "sea_lantern" },
    ]),
  },
];
