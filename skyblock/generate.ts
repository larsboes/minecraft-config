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
import { leavesTexture, saplingTexture } from "./textures.ts";
import { QUESTS, TREES } from "./trees.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const PACK = join(ROOT, "pack");
const MOD = join(ROOT, "mod");
const NS = "sky_trees";
const SKY = "skyblock";
/** Chance per leaf of the tree's own sapling, by Fortune level. */
const SAPLING_CHANCE = [0.05, 0.0625, 0.0833, 0.1];
const STICK_CHANCE = [0.02, 0.0222, 0.025, 0.0333];
/** How each Fortune level multiplies a tree's `chance`. */
const FORTUNE = [1, 1.25, 1.5, 2];

const { clean, emit } = createEmitter(PACK);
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
    "/// Each tree's sapling block and the feature it grows into.",
    `const TREES: [(&str, &str); ${TREES.length}] = [`,
    ...TREES.map((t) => `    ("${NS}:${t.id}_sapling", "${NS}:${t.id}"),`),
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
const luck = (chances: number[]) => ({ type: "minecraft:table_bonus", chances, enchantment: "minecraft:fortune" });
for (const tree of TREES) {
  const sapling = `${NS}:${tree.id}_sapling`;
  const leaves = `${NS}:${tree.id}_leaves`;
  const drops = FORTUNE.map((k) => Number(Math.min(1, tree.chance * k).toFixed(4)));
  await emit(`${NS}/loot_table/blocks/${tree.id}_sapling.json`, {
    type: "minecraft:block",
    pools: [{ rolls: 1, condition: { type: "minecraft:survives_explosion" }, entries: [{ type: "minecraft:item", name: sapling }] }],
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
// AE2's presses come from a meteorite's cube, and a void world has no meteorites.
await emit(`${SKY}/recipe/mysterious_cube.json`, {
  type: "minecraft:crafting_shaped",
  category: "misc",
  pattern: ["SQS", "QDQ", "SQS"],
  key: { S: "ae2:sky_stone_block", Q: "ae2:certus_quartz_crystal", D: "minecraft:diamond" },
  result: { id: "ae2:mysterious_cube" },
});

// -------------------------------------------------------------- island --

/** The grass layer. The player spawns in one corner and faces the tree in the other. */
const Y = 64;
const CHEST: [string, number][] = [
  [`${NS}:dirt_sapling`, 2],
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
await fn("load", [`scoreboard objectives add ${SKY} dummy`, `${UNLESS_BUILT} function ${SKY}:wait`]);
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
    description: { text: "One island, one tree, and a long way to autocrafting." },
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
      description: { text: q.how },
      frame: q.goal ? "goal" : "task",
      announce_to_chat: false,
    },
    criteria: { has: { trigger: "minecraft:inventory_changed", conditions: { items: [{ items: q.item }] } } },
  });
}
console.log(`Generated ${TREES.length} trees and ${QUESTS.length} quests.`);
