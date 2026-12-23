#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and the data/ tree for the replant pack.
 *
 * Break a crop and it replants itself at age 0, paid with one seed from its own drop.
 * A right-click cannot be the gesture: clicking a crop with an empty hand fires no
 * advancement trigger and moves no statistic, in vanilla and in Horizon alike.
 *
 * How: a mined statistic per crop marks the player. At the next scan, each seed item that dropped
 * since the last scan (no `replant.seen` tag, see lib/logs.ts) replants the block it lies in,
 * if that block is empty and stands on the crop's soil, and loses one from its count.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta, every } from "../../lib/datapack.ts";
import { SCAN_TICKS, markItemsSeen } from "../../lib/logs.ts";
import { CROPS } from "./replant.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);
const NS = "replant";
const mined = (id: string) => `${NS}.mined.${id}`;

const meta = createPackMeta("Replant — break a crop and it replants itself with one seed from its drop");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");
await clean();

await emit("minecraft/tags/function/load.json", { values: [`${NS}:load`] });

await emit(
  `${NS}/function/load.mcfunction`,
  [
    ...CROPS.map((c) => `scoreboard objectives add ${mined(c.id)} minecraft.mined:${c.block.replace(":", ".")}`),
    // 1 once a player broke a crop. The Quest Book reads it.
    `scoreboard objectives add ${NS}.crops dummy`,
    every(`${NS}:scan`, SCAN_TICKS),
  ].join("\n"),
);

await emit(`${NS}/function/scan.mcfunction`, [
  every(`${NS}:scan`, SCAN_TICKS),
  ...CROPS.map((c) => `execute as @a[scores={${mined(c.id)}=1..}] at @s run function ${NS}:hit`),
  markItemsSeen(NS),
].join("\n"));

// As the player, once per scan: the resets stop the scan's later lines from matching again.
await emit(`${NS}/function/hit.mcfunction`, [
  `scoreboard players set @s ${NS}.crops 1`,
  ...CROPS.map(
    (c) =>
      `execute if score @s ${mined(c.id)} matches 1.. as @e[type=minecraft:item,distance=..8,tag=!${NS}.seen] ` +
      `if items entity @s contents ${c.seed} at @s align xyz ` +
      `if block ~ ~ ~ #minecraft:air if block ~ ~-1 ~ ${c.soil} run function ${NS}:replant/${c.id}`,
  ),
  ...CROPS.map((c) => `scoreboard players reset @s ${mined(c.id)}`),
].join("\n"));

// As the seed item, at the corner of the empty block. The seed pays for the replant.
for (const c of CROPS) {
  await emit(`${NS}/function/replant/${c.id}.mcfunction`, [
    `setblock ~ ~ ~ ${c.block}`,
    'item modify entity @s contents {"type":"minecraft:set_count","count":-1,"add":true}',
  ].join("\n"));
}

console.log(`Generated replant for ${CROPS.length} crops.`);
