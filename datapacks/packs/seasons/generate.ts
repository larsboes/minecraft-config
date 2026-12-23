#!/usr/bin/env bun
import { writeFile } from "node:fs/promises";
import { join } from "node:path";
import { createEmitter, createPackMeta, every } from "../../lib/datapack.ts";

import { days } from "./calendar.json";

const root = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(root);
const seasons = [
  { name: "spring", particle: "cherry_leaves", sound: "beehive.work", height: 4, count: 4 },
  { name: "summer", particle: "firefly", sound: "firefly_bush.idle", height: 1, count: 6 },
  { name: "autumn", particle: "pale_oak_leaves", sound: "leaf_litter.step", height: 5, count: 6 },
  { name: "winter", particle: "snowflake", sound: "dry_grass.ambient", height: 5, count: 9 },
];
const biomes = [
  "forest", "flower_forest", "birch_forest", "old_growth_birch_forest", "dark_forest",
  "meadow", "plains", "sunflower_plains", "cherry_grove", "taiga", "old_growth_pine_taiga",
  "old_growth_spruce_taiga", "windswept_forest", "grove", "river",
];
const fn = (name: string, lines: string[]) => emit(`seasons/function/${name}.mcfunction`, lines.join("\n"));
await clean();
await writeFile(join(root, "pack.mcmeta"), JSON.stringify(createPackMeta("Seasons — woodland ambience"), null, 2) + "\n");
await emit("minecraft/tags/function/load.json", { values: ["seasons:load"] });
await fn("load", [
  "scoreboard objectives add seasons dummy",
  `scoreboard players set #length seasons ${days * 24000}`,
  `scoreboard players set #cycle seasons ${seasons.length}`,
  every("seasons:pulse", 40),
]);
await fn("pulse", [
  every("seasons:pulse", 40),
  "execute unless entity @a run return 0",
  "execute store result score #season seasons run time query time",
  "scoreboard players operation #season seasons /= #length seasons",
  "scoreboard players operation #season seasons %= #cycle seasons",
  "execute store result score #sky seasons run time query day",
  // Compare the player's feet to the terrain surface, ignoring the forest canopy.
  "execute as @a[tag=!seasons.off,gamemode=!spectator] at @s if dimension minecraft:overworld positioned over motion_blocking_no_leaves if entity @s[distance=..1.5] at @s run function seasons:biome",
]);
// Horizon validates function references before custom biome tags are available.
await fn("biome", biomes.map(b => `execute if biome ~ ~ ~ minecraft:${b} run return run function seasons:outside`));
await fn("outside", seasons.map(({ name }, i) =>
  `execute if score #season seasons matches ${i} run function seasons:${name}`));
for (const { name, particle, sound, height, count } of seasons) {
  await fn(name, [
    ...(name === "summer" ? ["execute if score #sky seasons matches ..11999 run return 0"] : []),
    `particle minecraft:${particle} ~ ~${height} ~ 4 1 4 0 ${count} normal @s`,
    "execute store result score #roll seasons run random value 1..16",
    `execute if score #roll seasons matches 1 run playsound minecraft:block.${sound} ambient @s ~ ~ ~ 0.18 0.9`,
  ]);
}
