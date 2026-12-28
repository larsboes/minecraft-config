#!/usr/bin/env bun
/**
 * Emits the skyblock datapack (pack/) and the generated half of the Sky Trees mod (mod/).
 * Nothing here runs on every tick: trees grow on vanilla's random ticks, quests are advancements,
 * and the island function stops for good once the island stands.
 *
 * Run: bun generate.ts
 */
import { mkdir, rm, writeFile } from "node:fs/promises";
import { dirname, join } from "node:path";
import { createEmitter, createPackMeta } from "../datapacks/lib/datapack.ts";
import { BUCKETS, CRUCIBLE_PATTERN, HEAT, MELTS, STONES, CROOK_SAPLING, CROOK_STRING, CRUSH, FURNACES, PATTERNS, COMPOST, FOOD_BONUS, LEVEL_BONUS, POT_FOOD, POT_IN, POT_LEVELS, POT_MAX, POT_OUT, POT_POINTS, POT_RANKS, POT_PATTERN, POT_OLD_MAX, potYields, SAPLING_CHANCE, SIEVE, STICK_CHANCE, STORAGE_RECIPES, TICKS_PER_HOUR, TOOLS, UNLOCKS } from "./gear.ts";
import { modExtras, packExtras } from "./emit-extras.ts";
import { HEART, ISLANDS, MACHINES, MEGA_TORCH, SOILS } from "./extras.ts";
import { guide, named } from "./guide.ts";
import { pages, TITLES } from "./pages.ts";
import { criteria, mapTable, questBook, questDone, rewardText } from "./quests.ts";
import { dustTexture, leavesTexture, meshTexture, saplingTexture, furnaceTexture, slotTexture, toolTexture } from "./textures.ts";
import { QUESTS, TIERS, TREES } from "./trees.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const PACK = join(ROOT, "pack");
const MOD = join(ROOT, "mod");
const NS = "sky_trees";
const SKY = "skyblock";
/** How each Fortune level multiplies a tree's `chance`. */
const FORTUNE = [1, 1.25, 1.5, 2];

const sieveTable = (item: string) => `${SKY}:sieve/${item.split(":")[1]}`;
const hammerTable = (item: string) => `${SKY}:hammer/${item.split(":")[1]}`;

const { clean, emit: write } = createEmitter(PACK);

/** The game's recipe book shows only what the player unlocked. Each of these unlocks itself once, without a toast. */
const unlock = (id: string) =>
  write(`${SKY}/advancement/recipe/${id.replace(":", "/")}.json`, {
    criteria: { joined: { trigger: "minecraft:tick" } },
    rewards: { recipes: [id] },
  });
/** One button in the book for all recipes that only differ in the biome. */
const GROUPS = ["island"];
async function emit(path: string, content: string | object) {
  const recipe = /^(\w+)\/recipe\/(\w+)\.json$/.exec(path);
  if (!recipe || typeof content === "string") return write(path, content);
  const group = GROUPS.find((g) => recipe[2].endsWith(`_${g}`));
  await write(path, { ...content, ...(group ? { group: `${NS}:${group}` } : {}), show_notification: false });
  await unlock(`${recipe[1]}:${recipe[2]}`);
}
async function put(path: string, content: Uint8Array | string | object) {
  const full = join(MOD, path);
  await mkdir(dirname(full), { recursive: true });
  const raw = typeof content === "string" || content instanceof Uint8Array;
  await writeFile(full, raw ? content : `${JSON.stringify(content, null, 2)}\n`);
}

// ----------------------------------------------------------------- mod --

for (const dir of ["assets", "data"]) await rm(join(MOD, dir), { recursive: true, force: true });
const lang: Record<string, string> = {};
for (const [i, tree] of TREES.entries()) {
  const sapling = `${tree.id}_sapling`;
  const leaves = `${tree.id}_leaves`;
  lang[`block.${NS}.${sapling}`] = `${tree.name} Sapling`;
  lang[`block.${NS}.${leaves}`] = `${tree.name} Leaves`;
  await put(`data/${NS}/horizon/block/${sapling}.json`, { template: "minecraft:oak_sapling", item: true });
  await put(`data/${NS}/horizon/block/${leaves}.json`, { template: "minecraft:oak_leaves", item: true });
  await put(`data/${NS}/worldgen/feature/${tree.id}.json`, {
    type: "minecraft:tree",
    below_trunk_provider: "minecraft:soil_beneath_tree",
    decorators: [],
    foliage_placer: { type: "minecraft:blob_foliage_placer", height: 3, offset: 0, radius: 2 },
    foliage_provider: { id: `${NS}:${leaves}`, properties: { distance: "7", persistent: "false", waterlogged: "false" } },
    ignore_vines: true,
    minimum_size: { type: "minecraft:two_layers_feature_size" },
    trunk_placer: { type: "minecraft:straight_trunk_placer", base_height: 4, height_rand_a: 1, height_rand_b: 0 },
    trunk_provider: { id: "minecraft:oak_log", properties: { axis: "y" } },
  });
  for (const [block, parent, key] of [
    [sapling, "minecraft:block/cross", "cross"],
    [leaves, "minecraft:block/cube_all", "all"],
  ] as const) {
    await put(`assets/${NS}/blockstates/${block}.json`, { variants: { "": { model: `${NS}:block/${block}` } } });
    await put(`assets/${NS}/models/block/${block}.json`, { parent, textures: { [key]: `${NS}:block/${block}` } });
  }
  await put(`assets/${NS}/models/item/${sapling}.json`, {
    parent: "minecraft:item/generated",
    textures: { layer0: `${NS}:block/${sapling}` },
  });
  await put(`assets/${NS}/items/${sapling}.json`, { model: { type: "minecraft:model", model: `${NS}:item/${sapling}` } });
  await put(`assets/${NS}/items/${leaves}.json`, { model: { type: "minecraft:model", model: `${NS}:block/${leaves}` } });
  await put(`assets/${NS}/textures/block/${sapling}.png`, saplingTexture(tree.color, i));
  await put(`assets/${NS}/textures/block/${leaves}.png`, leavesTexture(tree.color, i));
}

type Box = [number, number, number, number, number, number];
/** One cuboid with the same texture on every face. */
const box = ([x1, y1, z1, x2, y2, z2]: Box, texture: string) => ({
  from: [x1, y1, z1],
  to: [x2, y2, z2],
  faces: Object.fromEntries(["up", "down", "north", "south", "east", "west"].map((f) => [f, { texture }])),
});
const blockItem = (id: string, model = id) =>
  put(`assets/${NS}/items/${id}.json`, { model: { type: "minecraft:model", model: `${NS}:block/${model}` } });

// The Tree Pot. Its block entity holds what is in it, and the state shows it: the tree, a ripe crown while
// `stored` is 1, the soil by the pot's colour, and a skirt for the hopper.
const POT = box([2, 0, 2, 14, 7, 14], "#pot");
const POT_TEXTURES = ["minecraft:block/terracotta", ...SOILS.map((soil) => soil.pot)];
for (const [soil, texture] of POT_TEXTURES.entries()) {
  await put(`assets/${NS}/models/block/pot_${soil}.json`, {
    parent: "minecraft:block/block",
    textures: { pot: texture, particle: texture },
    elements: [POT],
  });
}
await put(`assets/${NS}/models/block/pot_hopper.json`, {
  textures: { hopper: "minecraft:block/hopper_outside", particle: "minecraft:block/hopper_outside" },
  elements: [box([1, 0, 1, 15, 3, 15], "#hopper")],
});
await put(`assets/${NS}/models/block/pot_growing.json`, {
  textures: { particle: "minecraft:block/terracotta" },
  elements: [45, -45].map((angle) => ({
    from: [2, 7, 8],
    to: [14, 16, 8],
    rotation: { origin: [8, 8, 8], axis: "y", angle },
    faces: { north: { uv: [0, 0, 16, 16], texture: "#plant" }, south: { uv: [0, 0, 16, 16], texture: "#plant" } },
  })),
});
const CROWN = [box([7, 7, 7, 9, 9, 9], "#log"), box([3, 9, 3, 13, 16, 13], "#leaves")];
const RIPE = { log: "minecraft:block/oak_log", particle: "minecraft:block/terracotta" };
await put(`assets/${NS}/models/block/pot_ripe.json`, { textures: RIPE, elements: CROWN });
await put(`assets/${NS}/models/block/pot_item.json`, {
  parent: "minecraft:block/block",
  textures: { ...RIPE, pot: POT_TEXTURES[0] },
  elements: [POT, ...CROWN],
});
for (const [n, soil] of ["minecraft:block/dirt", ...SOILS.map((s) => s.top)].entries()) {
  await put(`assets/${NS}/models/block/pot_soil_${n + 1}.json`, {
    textures: { soil, particle: "minecraft:block/terracotta" },
    elements: [box([3, 7, 3, 13, 7.1, 13], "#soil")],
  });
}
// A band around the pot shows its rank.
for (const [n, rank] of POT_RANKS.entries()) {
  await put(`assets/${NS}/models/block/pot_rank_${n + 1}.json`, {
    textures: { band: rank.band, particle: rank.band },
    elements: [box([1.8, 4, 1.8, 14.2, 5.5, 14.2], "#band")],
  });
}
const SOIL_STATES = ["0", ...POT_TEXTURES.map((_, n) => String(n + 1))];
lang[`block.${NS}.tree_pot`] = "Tree Pot";
await put(`data/${NS}/horizon/menu/tree_pot.json`, { slots: POT_IN + POT_OUT + POT_RANKS.length + 1, data_slots: 3, results: Array.from({ length: POT_OUT }, (_, n) => POT_IN + n) });
await put(`data/${NS}/horizon/block/tree_pot.json`, {
  template: "minecraft:glass",
  item: true,
  properties: { hardness: 0.6, sounds: "minecraft:terracotta", random_ticks: { property: "tree", values: TREES.map((t) => t.id) } },
  state_properties: {
    tree: { type: "enum", values: ["none", ...TREES.map((t) => t.id)] },
    soil: { type: "enum", values: SOIL_STATES },
    stored: { type: "enum", values: ["0", "1"] },
    hopper: { type: "enum", values: ["no", "yes"] },
    rank: { type: "enum", values: ["0", ...POT_RANKS.map((_, n) => String(n + 1))] },
  },
  default_state: { tree: "none", soil: "0", stored: "0", hopper: "no", rank: "0" },
  shapes: { default: [[0.125, 0, 0.125, 0.875, 1, 0.875]] },
});
await put(`assets/${NS}/blockstates/tree_pot.json`, {
  multipart: [
    ...SOIL_STATES.map((soil) => ({ when: { soil }, apply: { model: `${NS}:block/pot_${Math.max(0, Number(soil) - 1)}` } })),
    ...SOIL_STATES.slice(1).map((soil) => ({ when: { soil }, apply: { model: `${NS}:block/pot_soil_${soil}` } })),
    { when: { hopper: "yes" }, apply: { model: `${NS}:block/pot_hopper` } },
    ...POT_RANKS.map((_, n) => ({ when: { rank: String(n + 1) }, apply: { model: `${NS}:block/pot_rank_${n + 1}` } })),
    ...TREES.flatMap((t) => [
      { when: { tree: t.id, stored: "0" }, apply: { model: `${NS}:block/${t.id}_pot` } },
      { when: { tree: t.id, stored: "1" }, apply: { model: `${NS}:block/${t.id}_pot_ripe` } },
    ]),
  ],
});
await blockItem("tree_pot", "pot_0");
for (const slot of ["soil", "sapling", "hopper", "food"] as const) await put(`assets/${NS}/textures/gui/sprites/container/slot/pot_${slot}.png`, slotTexture(slot));
// Older worlds have one pot block per tree. The mod turns each into a Tree Pot, see pots.rs.
for (const tree of TREES) {
  const pot = `${tree.id}_pot`;
  lang[`block.${NS}.${pot}`] = `Potted ${tree.name} Tree`;
  const stored = Array.from({ length: POT_OLD_MAX + 1 }, (_, n) => String(n));
  await put(`data/${NS}/horizon/block/${pot}.json`, {
    template: "minecraft:glass",
    item: true,
    properties: { hardness: 0.6, sounds: "minecraft:terracotta", random_ticks: { property: "stored", values: stored } },
    state_properties: {
      soil: { type: "enum", values: POT_TEXTURES.map((_, n) => String(n)) },
      stored: { type: "enum", values: stored },
      hopper: { type: "enum", values: ["no", "yes"] },
    },
    default_state: { soil: "0", stored: "0", hopper: "no" },
    shapes: { default: [[0.125, 0, 0.125, 0.875, 1, 0.875]] },
  });
  await put(`assets/${NS}/blockstates/${pot}.json`, {
    multipart: [
      ...POT_TEXTURES.map((_, soil) => ({ when: { soil: String(soil) }, apply: { model: `${NS}:block/pot_${soil}` } })),
      { when: { hopper: "yes" }, apply: { model: `${NS}:block/pot_hopper` } },
      { when: { stored: "0" }, apply: { model: `${NS}:block/${pot}` } },
      { when: { stored: stored.slice(1).join("|") }, apply: { model: `${NS}:block/${pot}_ripe` } },
    ],
  });
  const leaves = `${NS}:block/${tree.id}_leaves`;
  await put(`assets/${NS}/models/block/${pot}.json`, { parent: `${NS}:block/pot_growing`, textures: { plant: `${NS}:block/${tree.id}_sapling` } });
  await put(`assets/${NS}/models/block/${pot}_ripe.json`, { parent: `${NS}:block/pot_ripe`, textures: { leaves } });
  await put(`assets/${NS}/models/block/${pot}_item.json`, { parent: `${NS}:block/pot_item`, textures: { leaves } });
  await blockItem(pot, `${pot}_item`);
}

lang[`block.${NS}.sieve`] = "Sieve";
await put(`data/${NS}/horizon/block/sieve.json`, {
  template: "minecraft:glass",
  item: true,
  properties: { hardness: 1, sounds: "minecraft:oak_planks" },
  shapes: { default: [[0, 0, 0, 1, 0.75, 1]] },
});
await put(`assets/${NS}/blockstates/sieve.json`, { variants: { "": { model: `${NS}:block/sieve` } } });
await put(`assets/${NS}/models/block/sieve.json`, {
  parent: "minecraft:block/block",
  textures: { wood: "minecraft:block/oak_planks", mesh: `${NS}:block/mesh`, particle: "minecraft:block/oak_planks" },
  elements: [
    ...([[1, 0, 1], [13, 0, 1], [1, 0, 13], [13, 0, 13]] as const).map(([x, y, z]) => box([x, y, z, x + 2, 8, z + 2], "#wood")),
    ...([[0, 8, 0, 16, 12, 1], [0, 8, 15, 16, 12, 16], [0, 8, 1, 1, 12, 15], [15, 8, 1, 16, 12, 15]] as Box[]).map((b) => box(b, "#wood")),
    box([1, 9, 1, 15, 9.5, 15], "#mesh"),
  ],
});
await blockItem("sieve");
await put(`assets/${NS}/textures/block/mesh.png`, meshTexture());

// The Crucible. The state shows how many buckets of lava are in it, or the stone on the way.
const LAVA_LEVELS = Array.from({ length: BUCKETS + 1 }, (_, n) => String(n));
lang[`block.${NS}.crucible`] = "Crucible";
await put(`data/${NS}/horizon/block/crucible.json`, {
  template: "minecraft:glass",
  item: true,
  properties: { hardness: 1.5, sounds: "minecraft:bricks", random_ticks: { property: "stone", values: ["1"] } },
  state_properties: { stone: { type: "enum", values: ["0", "1"] }, lava: { type: "enum", values: LAVA_LEVELS } },
  default_state: { stone: "0", lava: "0" },
});
await put(`assets/${NS}/models/block/crucible.json`, {
  parent: "minecraft:block/block",
  textures: { side: "minecraft:block/bricks", particle: "minecraft:block/bricks" },
  elements: [
    ...([[0, 0, 0, 4, 3, 4], [12, 0, 0, 16, 3, 4], [0, 0, 12, 4, 3, 16], [12, 0, 12, 16, 3, 16]] as Box[]).map((b) => box(b, "#side")),
    ...([[0, 3, 0, 16, 5, 16], [0, 5, 0, 16, 16, 2], [0, 5, 14, 16, 16, 16], [0, 5, 2, 2, 16, 14], [14, 5, 2, 16, 16, 14]] as Box[]).map((b) => box(b, "#side")),
  ],
});
const filled = (name: string, top: number, texture: string) =>
  put(`assets/${NS}/models/block/crucible_${name}.json`, { textures: { inside: texture, particle: "minecraft:block/bricks" }, elements: [box([2, top - 0.1, 2, 14, top, 14], "#inside")] });
await filled("stone", 6.5, "minecraft:block/cobblestone");
for (const n of LAVA_LEVELS.slice(1)) await filled(`lava_${n}`, 5 + Number(n) * 2.5, "minecraft:block/lava_still");
await put(`assets/${NS}/blockstates/crucible.json`, {
  multipart: [
    { apply: { model: `${NS}:block/crucible` } },
    { when: { stone: "1", lava: "0" }, apply: { model: `${NS}:block/crucible_stone` } },
    ...LAVA_LEVELS.slice(1).map((lava) => ({ when: { lava }, apply: { model: `${NS}:block/crucible_lava_${lava}` } })),
  ],
});
await blockItem("crucible");

lang[`block.${NS}.end_gate`] = "End Gate";
await put(`data/${NS}/horizon/block/end_gate.json`, {
  template: "minecraft:glass",
  item: true,
  properties: { hardness: 3, sounds: "minecraft:end_stone" },
  shapes: { default: [[0, 0, 0, 1, 0.8125, 1]] },
});
await put(`assets/${NS}/blockstates/end_gate.json`, { variants: { "": { model: `${NS}:block/end_gate` } } });
await put(`assets/${NS}/models/block/end_gate.json`, { parent: "minecraft:block/end_portal_frame" });
await blockItem("end_gate");

lang[`block.${NS}.dust`] = "Dust";
await put(`data/${NS}/horizon/block/dust.json`, { template: "minecraft:sand", item: true });
await put(`assets/${NS}/blockstates/dust.json`, { variants: { "": { model: `${NS}:block/dust` } } });
await put(`assets/${NS}/models/block/dust.json`, { parent: "minecraft:block/cube_all", textures: { all: `${NS}:block/dust` } });
await blockItem("dust");
await put(`assets/${NS}/textures/block/dust.png`, dustTexture());

const MINES = { crook: ["#minecraft:mineable/hoe"], hammer: ["#minecraft:mineable/pickaxe", "#minecraft:mineable/shovel"] };
const TIER: Record<string, string> = { stone: "stone", iron: "iron", diamond: "diamond" };
for (const tool of TOOLS) {
  lang[`item.${NS}.${tool.id}`] = tool.name;
  const tier = TIER[tool.template.split(":")[1].split("_")[0]];
  await put(`data/${NS}/horizon/item/${tool.id}.json`, {
    template: tool.template,
    components: {
      "minecraft:tool": {
        rules: [
          { blocks: `#minecraft:incorrect_for_${tier}_tool`, correct_for_drops: false },
          ...MINES[tool.kind].map((blocks) => ({ blocks, speed: tool.speed, correct_for_drops: true })),
        ],
      },
    },
  });
  await put(`assets/${NS}/models/item/${tool.id}.json`, { parent: "minecraft:item/handheld", textures: { layer0: `${NS}:item/${tool.id}` } });
  await put(`assets/${NS}/items/${tool.id}.json`, { model: { type: "minecraft:model", model: `${NS}:item/${tool.id}` } });
  await put(`assets/${NS}/textures/item/${tool.id}.png`, toolTexture(tool.kind, tool.color));
}
const toolIds = (kind: string) => TOOLS.filter((t) => t.kind === kind).map((t) => `${NS}:${t.id}`);
for (const kind of ["crook", "hammer"]) await put(`data/${NS}/tags/item/${kind}s.json`, { values: toolIds(kind) });
await put("data/minecraft/tags/item/hoes.json", { values: toolIds("crook") });
await put("data/minecraft/tags/item/pickaxes.json", { values: toolIds("hammer") });
await put("data/minecraft/tags/block/mineable/shovel.json", { values: [`${NS}:dust`, ...ISLANDS.map((i) => `${NS}:${i.id}_island`)] });
await put("data/minecraft/tags/block/mineable/pickaxe.json", { values: [`${NS}:end_gate`, `${NS}:${HEART.id}`, ...MACHINES.map((m) => `${NS}:${m.id}`), `${NS}:tree_pot`, `${NS}:crucible`, ...TREES.map((t) => `${NS}:${t.id}_pot`)] });
await put("data/minecraft/tags/block/mineable/axe.json", { values: [`${NS}:sieve`, `${NS}:${MEGA_TORCH.id}`] });
await put("data/minecraft/tags/block/mineable/hoe.json", { values: TREES.map((t) => `${NS}:${t.id}_leaves`) });
await modExtras(NS, lang, put);
for (const f of FURNACES) {
  lang[`item.${NS}.${f.id}`] = f.name;
  await put(`data/${NS}/horizon/item/${f.id}.json`, { template: "minecraft:stick" });
  await put(`assets/${NS}/models/item/${f.id}.json`, { parent: "minecraft:item/generated", textures: { layer0: `${NS}:item/${f.id}` } });
  await put(`assets/${NS}/items/${f.id}.json`, { model: { type: "minecraft:model", model: `${NS}:item/${f.id}` } });
  await put(`assets/${NS}/textures/item/${f.id}.png`, furnaceTexture(f.color));
}
const furnaceItems = [...new Set(FURNACES.flatMap((f) => [`${NS}:${f.id}`, ...f.from, ...Object.values(f.parts)]))];
await mkdir(join(ROOT, "compat"), { recursive: true });
await writeFile(
  join(ROOT, "compat/furnaces.generated.rs"),
  [
    "// Written by skyblock/generate.ts from gear.ts.",
    "/// The furnace upgrades of Sky Trees.",
    `const FURNACES: [(&str, Oven); ${FURNACES.length}] = [`,
    ...FURNACES.map((f) => `    ("${f.id}", Oven { kind: "minecraft:smelting", speed: ${f.speed}, fuel: ${f.fuel} }),`),
    "];",
    "/// Every item in their recipes. The recipe code knows only items that were named to it at the start.",
    `pub const FURNACE_ITEMS: [&str; ${furnaceItems.length}] = [`,
    ...furnaceItems.map((item) => `    "${item}",`),
    "];",
    "",
  ].join("\n"),
);
await put(`assets/${NS}/jei_horizon/pages.json`, `[\n${pages(NS).map((page) => JSON.stringify(page)).join(",\n")}\n]\n`);
for (const [id, title] of Object.entries(TITLES)) lang[`jei_horizon.category.${NS}.${id}`] = title;
Object.assign(lang, guide(NS));
await put(`assets/${NS}/lang/en_us.json`, lang);
for (const registry of ["block", "item"]) {
  for (const [tag, kind] of [["saplings", "sapling"], ["leaves", "leaves"]]) {
    await put(`data/minecraft/tags/${registry}/${tag}.json`, { values: TREES.map((t) => `${NS}:${t.id}_${kind}`) });
  }
}
await put(
  "src/trees.generated.rs",
  [
    "// Written by skyblock/generate.ts from trees.ts.",
    "/// Each tree's sapling block, the feature it grows into, and how many crouches it takes on average to act on it.",
    `const TREES: [(&str, &str, i32); ${TREES.length}] = [`,
    ...TREES.map((t) => `    ("${NS}:${t.id}_sapling", "${NS}:${t.id}", ${TIERS[t.tier].patience}),`),
    "];",
    "/// How many different items a pot grows.",
    `const POT_SLOTS: usize = ${potYields(TREES[0]).length};`,
    "/// Each tree, its pot block of older worlds, and what a pot grows with how many a random tick adds on average, times 10000.",
    `const POTS: [(&str, &str, [(&str, i32); POT_SLOTS]); ${TREES.length}] = [`,
    ...TREES.map((t) => `    ("${t.id}", "${NS}:${t.id}_pot", [${potYields(t).map(([item, n]) => `("${item}", ${Math.round(n * 10000)})`).join(", ")}]),`),
    "];",
    `const POT_MAX: u32 = ${POT_MAX};`,
    "/// The Tree Pot's slots for soil, sapling and hopper come first, then those for what grew.",
    `const POT_IN: usize = ${POT_IN};`,
    `const POT_OUT: usize = ${POT_OUT};`,
    "/// What a pot can become: the name, the item it costs, its name, and how many. Each one holds one more tree.",
    `const POT_RANKS: [(&str, &str, &str, u32); ${POT_RANKS.length}] = [${POT_RANKS.map((r) => `("${r.name}", "${r.item}", "${named(r.item)}", ${r.count})`).join(", ")}];`,
    "/// What feeds a pot, and for how many harvests.",
    `const POT_FOOD: [(&str, i32); ${POT_FOOD.length}] = [${POT_FOOD.map(([id, n]) => `("${id}", ${n})`).join(", ")}];`,
    `const POT_LEVELS: i32 = ${POT_LEVELS};`,
    `const POT_POINTS: i32 = ${POT_POINTS};`,
    "/// In tenths of the speed in dirt.",
    `const LEVEL_BONUS: i32 = ${LEVEL_BONUS};`,
    `const FOOD_BONUS: i32 = ${FOOD_BONUS};`,
    "/// What the Crucible melts, how many make a bucket of lava, and how many buckets it holds.",
    `const MELTS: [&str; ${MELTS.length}] = [${MELTS.map((id) => `"${id}"`).join(", ")}];`,
    `const STONES: u32 = ${STONES};`,
    `const CRUCIBLE_BUCKETS: u32 = ${BUCKETS};`,
    "/// What heats it from below, and how many stones that melts at a random tick.",
    `const HEAT: [(&str, u32); ${HEAT.flatMap((h) => h.blocks).length}] = [${HEAT.flatMap((h) => h.blocks.map((id) => `("${id}", ${h.stones})`)).join(", ")}];`,
    "/// What the sieve takes, and the loot table it rolls.",
    `const SIEVE: [(&str, &str); ${Object.keys(SIEVE).length}] = [`,
    ...Object.keys(SIEVE).map((item) => `    ("${item}", "${sieveTable(item)}"),`),
    "];",
    "/// What the auto hammer takes, and the loot table it rolls.",
    `const HAMMER: [(&str, &str); ${CRUSH.length}] = [`,
    ...CRUSH.map(([item]) => `    ("${item}", "${hammerTable(item)}"),`),
    "];",
    "/// The soils in the order of the pot's `soil` state, from 1, and how much faster each one grows.",
    `const SOILS: [(&str, i32); ${SOILS.length}] = [`,
    ...SOILS.map((soil) => `    ("${NS}:${soil.id}", ${soil.speed}),`),
    "];",
    "/// Random ticks of one block in an hour, times 100.",
    `const HOUR: i32 = ${Math.round(TICKS_PER_HOUR * 100)};`,
    "/// The island blocks and the function each one runs.",
    `const ISLANDS: [(&str, &str); ${ISLANDS.length}] = [`,
    ...ISLANDS.map((i) => `    ("${NS}:${i.id}_island", "${SKY}:islands/${i.id}"),`),
    "];",
    "",
  ].join("\n"),
);

// ------------------------------------------------------- world and loot --

await clean();
await mkdir(PACK, { recursive: true });
const meta = createPackMeta("Skyblock tech: void world, resource trees and quests");
await writeFile(join(PACK, "pack.mcmeta"), `${JSON.stringify(meta, null, 2)}\n`);

// Plains, not the_void: the void biome spawns no animals or monsters.
await emit("minecraft/dimension/overworld.json", {
  type: "minecraft:overworld",
  generator: {
    type: "minecraft:flat",
    settings: {
      biome: "minecraft:plains",
      features: false,
      lakes: false,
      layers: [{ block: "minecraft:air", height: 1 }],
      structure_overrides: [],
    },
  },
});

const cut = { type: "minecraft:any_of", terms: ["minecraft:tool/can_shear", "minecraft:tool/can_silk_touch"] };
const uncut = { type: "minecraft:inverted", term: cut };
// A tag, because Horizon's match_tool never matches a list of items.
const holding = (kind: string) => ({ type: "minecraft:match_tool", predicate: { items: `#${NS}:${kind}s` } });
const chance = (value: number) => ({ type: "minecraft:random_chance", chance: value });
/** The pools a crook adds to a leaf block: a second roll of its drops, more saplings, and string. */
const crookPools = (sapling: string, drop?: [string, number]) =>
  ([[sapling, CROOK_SAPLING], ["minecraft:string", CROOK_STRING], ...(drop ? [drop] : [])] as [string, number][]).map(([name, p]) => ({
    rolls: 1,
    // Not with Silk Touch: it returns the leaf, so the same leaf would pay again and again.
    condition: { type: "minecraft:all_of", terms: [holding("crook"), uncut] },
    entries: [{ type: "minecraft:item", condition: chance(p), name }],
  }));
const selfDrop = (name: string) => ({
  type: "minecraft:block",
  pools: [{ rolls: 1, condition: { type: "minecraft:survives_explosion" }, entries: [{ type: "minecraft:item", name }] }],
});
const luck = (chances: number[]) => ({ type: "minecraft:table_bonus", chances, enchantment: "minecraft:fortune" });
for (const tree of TREES) {
  const sapling = `${NS}:${tree.id}_sapling`;
  const leaves = `${NS}:${tree.id}_leaves`;
  const drops = FORTUNE.map((k) => Number(Math.min(1, tree.chance * k).toFixed(4)));
  await emit(`${NS}/loot_table/blocks/${tree.id}_sapling.json`, selfDrop(sapling));
  // A pot of an older world that breaks gives the new pot and what belongs in it.
  const pot = `${NS}:${tree.id}_pot`;
  await emit(`${NS}/loot_table/blocks/${tree.id}_pot.json`, {
    type: "minecraft:block",
    pools: [
      ...selfDrop(`${NS}:tree_pot`).pools,
      ...selfDrop(sapling).pools,
      ...["minecraft:dirt", ...SOILS.map((soil) => `${NS}:${soil.id}`)].map((name, n) => ({
        rolls: 1,
        condition: { type: "minecraft:match_block", blocks: pot, state: { soil: String(n) } },
        entries: [{ type: "minecraft:item", name }],
      })),
      {
        rolls: 1,
        condition: { type: "minecraft:match_block", blocks: pot, state: { hopper: "yes" } },
        entries: [{ type: "minecraft:item", name: "minecraft:hopper" }],
      },
    ],
  });
  await emit(`${NS}/loot_table/blocks/${tree.id}_leaves.json`, {
    type: "minecraft:block",
    pools: [
      {
        rolls: 1,
        entries: [
          {
            type: "minecraft:alternatives",
            children: [
              { type: "minecraft:item", condition: cut, name: leaves },
              { type: "minecraft:item", condition: luck(SAPLING_CHANCE), name: sapling },
            ],
          },
        ],
      },
      { rolls: 1, condition: uncut, entries: [{ type: "minecraft:item", condition: luck(drops), name: tree.drop }] },
      { rolls: 1, condition: uncut, entries: [{ type: "minecraft:item", condition: luck(STICK_CHANCE), name: "minecraft:stick" }] },
      ...crookPools(sapling, [tree.drop, tree.chance]),
    ],
  });
  await emit(`${NS}/recipe/${tree.id}_sapling.json`, {
    type: "minecraft:crafting_shaped",
    category: "misc",
    pattern: ["###", "#S#", "###"],
    key: { "#": tree.ring, S: tree.from },
    result: { id: sapling },
  });
}
// Horizon preloads mod tags before mod enchantments. The local native build leaves this entry to the world pack.
await emit("minecraft/tags/enchantment/non_treasure.json", { values: ["apothic_spawners:capturing"] });
// Farmer's Delight points the hoglin at a table of an add-on that is not installed, so a hoglin would drop nothing.
await emit("nethersdelight/loot_table/replace/entities/hoglin.json", {
  type: "minecraft:entity",
  pools: [["porkchop", 2, 4], ["leather", 0, 1]].map(([item, min, max]) => ({
    rolls: 1,
    entries: [{ type: "minecraft:item", name: `minecraft:${item}`, modifier: { type: "minecraft:set_count", count: { type: "minecraft:uniform", min, max } } }],
  })),
});
// It adds an item of the same missing add-on to the piglins' trades, so 1 trade in 25 would give nothing.
await emit("nethersdelight/loot_table/inject/gameplay/piglin_bartering.json", {
  type: "minecraft:barter",
  pools: [{ rolls: 1, entries: [{ type: "minecraft:item", name: "minecraft:quartz", modifier: { type: "minecraft:set_count", count: { type: "minecraft:uniform", min: 5, max: 12 } } }] }],
});
// The oak on the island, so the crook helps from the first minute.
await emit("minecraft/loot_table/blocks/oak_leaves.json", {
  type: "minecraft:block",
  pools: [
    {
      rolls: 1,
      entries: [
        {
          type: "minecraft:alternatives",
          children: [
            { type: "minecraft:item", condition: cut, name: "minecraft:oak_leaves" },
            { type: "minecraft:item", condition: luck(SAPLING_CHANCE), name: "minecraft:oak_sapling" },
          ],
        },
      ],
    },
    { rolls: 1, condition: uncut, entries: [{ type: "minecraft:item", condition: luck(STICK_CHANCE), name: "minecraft:stick" }] },
    { rolls: 1, condition: uncut, entries: [{ type: "minecraft:item", condition: luck([0.005, 0.0056, 0.0063, 0.0083]), name: "minecraft:apple" }] },
    ...crookPools("minecraft:oak_sapling"),
  ],
});
for (const [block, result] of CRUSH) {
  const normal: object[] = [{ type: "minecraft:item", condition: { type: "minecraft:survives_explosion" }, name: block }];
  // Gravel keeps its flint.
  if (block === "minecraft:gravel") {
    normal.unshift(
      { type: "minecraft:item", condition: "minecraft:tool/can_silk_touch", name: block },
      { type: "minecraft:item", condition: luck([0.1, 0.1429, 0.25, 1]), name: "minecraft:flint" },
    );
  }
  await emit(`minecraft/loot_table/blocks/${block.split(":")[1]}.json`, {
    type: "minecraft:block",
    pools: [
      {
        rolls: 1,
        entries: [
          { type: "minecraft:alternatives", children: [{ type: "minecraft:item", condition: holding("hammer"), name: result }, ...normal] },
        ],
      },
    ],
  });
}
for (const [item, results] of Object.entries(SIEVE)) {
  await emit(`${SKY}/loot_table/sieve/${item.split(":")[1]}.json`, {
    type: "minecraft:chest",
    pools: results.map(([name, p]) => ({ rolls: 1, entries: [{ type: "minecraft:item", condition: chance(p), name }] })),
  });
}
// The level and the rank stay with a broken pot. pots.rs gives the components.
await emit(`${NS}/loot_table/blocks/tree_pot.json`, {
  type: "minecraft:block",
  pools: [
    {
      rolls: 1,
      condition: { type: "minecraft:survives_explosion" },
      entries: [{ type: "minecraft:item", name: `${NS}:tree_pot`, modifier: { type: "minecraft:copy_components", source: "block_entity", include: ["minecraft:custom_data", "minecraft:lore"] } }],
    },
  ],
});
for (const id of ["crucible", "dust", "sieve", "end_gate", MEGA_TORCH.id, HEART.id, ...MACHINES.map((m) => m.id), ...ISLANDS.map((i) => `${i.id}_island`)]) await emit(`${NS}/loot_table/blocks/${id}.json`, selfDrop(`${NS}:${id}`));
for (const tool of TOOLS) {
  await emit(`${NS}/recipe/${tool.id}.json`, {
    type: "minecraft:crafting_shaped",
    category: "equipment",
    pattern: PATTERNS[tool.kind],
    key: { "#": tool.material, S: "minecraft:stick" },
    result: { id: `${NS}:${tool.id}` },
  });
}
await emit(`${NS}/recipe/tree_pot.json`, {
  type: "minecraft:crafting_shaped",
  category: "misc",
  pattern: POT_PATTERN,
  key: { B: "minecraft:brick" },
  result: { id: `${NS}:tree_pot` },
});
await emit(`${NS}/recipe/${COMPOST.id}.json`, {
  type: "minecraft:crafting_shaped",
  category: "misc",
  pattern: COMPOST.pattern,
  key: COMPOST.key,
  result: { id: `${NS}:${COMPOST.id}` },
});
for (const f of FURNACES) {
  // This kind keeps the settings of the upgrade in the middle.
  await emit(`${NS}/recipe/${f.id}.json`, {
    type: "sophisticatedcore:upgrade_next_tier",
    pattern: f.pattern,
    key: Object.fromEntries([...Object.entries(f.parts).map(([letter, item]) => [letter, [item]]), ["U", f.from]]),
    result: { id: `${NS}:${f.id}`, count: 1 },
    copy: "U",
  });
}
await emit(`${NS}/recipe/crucible.json`, {
  type: "minecraft:crafting_shaped",
  category: "misc",
  pattern: CRUCIBLE_PATTERN,
  key: { B: "minecraft:brick" },
  result: { id: `${NS}:crucible` },
});
await emit(`${NS}/recipe/sieve.json`, {
  type: "minecraft:crafting_shaped",
  category: "misc",
  pattern: ["PSP", "PSP", "S S"],
  key: { P: "#minecraft:planks", S: "minecraft:stick" },
  result: { id: `${NS}:sieve` },
});
// A void world has no stronghold.
await emit(`${NS}/recipe/end_gate.json`, {
  type: "minecraft:crafting_shaped",
  category: "misc",
  pattern: ["SPS", "PDP", "SPS"],
  key: { S: "ae2:sky_stone_block", P: "minecraft:ender_eye", D: "minecraft:diamond_block" },
  result: { id: `${NS}:end_gate` },
});
for (const { id, pattern, key, result, count } of STORAGE_RECIPES) {
  await emit(`${SKY}/recipe/${id}.json`, {
    type: "minecraft:crafting_shaped",
    category: "misc",
    pattern,
    key,
    result: { id: result, ...(count ? { count } : {}) },
  });
}
for (const id of UNLOCKS) await unlock(id);
await packExtras(NS, SKY, emit, hammerTable);
// AE2's presses come from a meteorite's cube, and a void world has no meteorites.
await emit(`${SKY}/recipe/mysterious_cube.json`, {
  type: "minecraft:crafting_shaped",
  category: "misc",
  pattern: ["SQS", "QDQ", "SQS"],
  key: { S: "ae2:sky_stone_block", Q: "ae2:certus_quartz_crystal", D: "minecraft:diamond" },
  result: { id: "ae2:mysterious_cube" },
});

// Bastions are far away, and a void world has none near the island.
await emit(`${SKY}/recipe/netherite_upgrade.json`, {
  type: "minecraft:crafting_shaped",
  category: "misc",
  pattern: ["DOD", "DND", "DDD"],
  key: { D: "minecraft:diamond", O: "minecraft:obsidian", N: "minecraft:netherrack" },
  result: { id: "minecraft:netherite_upgrade_smithing_template" },
});

// -------------------------------------------------------------- island --

/** The grass layer. The player spawns in one corner and faces the tree in the other. */
const Y = 64;
const CHEST: [string, number][] = [
  [`${NS}:dirt_sapling`, 2],
  [`${NS}:quest_book`, 1],
  ["minecraft:oak_sapling", 2],
  ["minecraft:bone_meal", 24],
  ["minecraft:water_bucket", 1],
  ["minecraft:water_bucket", 1],
  ["minecraft:lava_bucket", 1],
  ["minecraft:bread", 12],
  ["minecraft:sugar_cane", 1],
  ["minecraft:pumpkin_seeds", 1],
];
const fn = (name: string, lines: string[]) => emit(`${SKY}/function/${name}.mcfunction`, lines.join("\n"));
const UNLESS_BUILT = `execute unless score #island ${SKY} matches 1 run`;

await emit("minecraft/tags/function/load.json", { values: [`${SKY}:load`] });
await fn("load", [`scoreboard objectives add ${SKY} dummy`, `function ${SKY}:quests/load`, `execute unless score #keep ${SKY} matches 1 run function ${SKY}:keep_items`, `${UNLESS_BUILT} function ${SKY}:wait`]);
// Falling into the void would lose everything. Once per world, so a player can turn it off.
await fn("keep_items", ["gamerule minecraft:keep_inventory true", `scoreboard players set #keep ${SKY} 1`]);
await fn("wait", [
  "execute in minecraft:overworld run forceload add 0 0",
  `execute in minecraft:overworld if loaded 0 ${Y} 0 run function ${SKY}:island`,
  `${UNLESS_BUILT} schedule function ${SKY}:wait 5t replace`,
]);
await fn("island", [
  `fill 3 ${Y - 3} 3 9 ${Y - 1} 9 minecraft:dirt`,
  `fill 3 ${Y} 3 9 ${Y} 9 minecraft:grass_block`,
  `setblock 6 ${Y - 3} 6 minecraft:bedrock`,
  `place feature minecraft:oak 8 ${Y + 1} 8`,
  `setblock 4 ${Y + 1} 8 minecraft:chest[facing=north]`,
  ...CHEST.map(([item, count], slot) => `item replace block 4 ${Y + 1} 8 container.${slot} with ${item} ${count}`),
  `setworldspawn 4 ${Y + 1} 4`,
  "gamerule minecraft:respawn_radius 0",
  `scoreboard players set #island ${SKY} 1`,
  "forceload remove 0 0",
  `execute as @a run function ${SKY}:arrive`,
]);
await fn("arrive", [`execute in minecraft:overworld run tp @s 4.5 ${Y + 1} 4.5 -45 10`]);

// -------------------------------------------------------------- quests --

await emit(`${SKY}/advancement/root.json`, {
  display: {
    icon: { id: `${NS}:dirt_sapling` },
    title: { text: "Skyblock Tech" },
    description: { text: "One island, one tree, and a long way to autocrafting. The Quest Map shows the steps, recipes and rewards." },
    background: "minecraft:gui/advancements/backgrounds/adventure",
    show_toast: false,
    announce_to_chat: false,
  },
  criteria: { joined: { trigger: "minecraft:tick" } },
  rewards: { function: `${SKY}:arrive` },
});
for (const q of QUESTS) {
  await emit(`${SKY}/advancement/${q.id}.json`, {
    parent: `${SKY}:${q.parent}`,
    display: {
      icon: { id: q.item },
      title: { text: q.title },
      description: { text: `${q.how}\nReward: ${rewardText(q)}` },
      frame: q.goal ? "goal" : "task",
      announce_to_chat: false,
    },
    criteria: criteria(q),
    rewards: { function: questDone(SKY, q) },
  });
}
await questBook(SKY, emit);
await put("src/quests.generated.rs", mapTable(NS));
console.log(`Generated ${TREES.length} trees and ${QUESTS.length} quests.`);
