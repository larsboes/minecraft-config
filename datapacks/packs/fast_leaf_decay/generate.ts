#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for the fast_leaf_decay pack.
 *
 * When a player breaks a natural log, a marker at that block clears the leaves that vanilla
 * would let decay anyway: persistent=false (grown, not placed) and distance=7 (no log within
 * six blocks). They drop their normal loot. Leaves of other trees and placed leaves stay.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta, every } from "../../lib/datapack.ts";
import { NATURAL_LOGS, SCAN_TICKS, atBrokenLog, markItemsSeen, minedObjective, minedObjectiveSetup } from "../../lib/logs.ts";
import { LEAF_DECAY_CONFIG } from "./fast_leaf_decay.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);
const NS = "fast_leaf_decay";
const { decayRadius: r, pulseTicks } = LEAF_DECAY_CONFIG;
const lastPulse = Math.max(...pulseTicks);

const meta = createPackMeta(
  "Fast Leaf Decay — leaves of a tree you cut fall within seconds, with their normal drops",
);
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");
await clean();

await emit("minecraft/tags/function/load.json", { values: [`${NS}:load`] });

await emit(`${NS}/function/load.mcfunction`, [
  `scoreboard objectives add ${NS}.timer dummy`,
  ...minedObjectiveSetup(NS),
  every(`${NS}:scan`, SCAN_TICKS),
  // Markers left from before a restart need the pulse loop again.
  every(`${NS}:pulses`, 1),
].join("\n"));

await emit(`${NS}/function/scan.mcfunction`, [
  every(`${NS}:scan`, SCAN_TICKS),
  ...NATURAL_LOGS.map((log) => `execute as @a[scores={${minedObjective(NS, log)}=1..}] run function ${NS}:hit`),
  markItemsSeen(NS),
].join("\n"));

// Once per player and scan: the resets stop the scan's later lines from matching this player again.
await emit(`${NS}/function/hit.mcfunction`, [
  `execute at @s run ${atBrokenLog(NS, `function ${NS}:mark`)}`,
  ...NATURAL_LOGS.map((log) => `scoreboard players reset @s ${minedObjective(NS, log)}`),
].join("\n"));

await emit(`${NS}/function/mark.mcfunction`, [
  `summon minecraft:marker ~ ~ ~ {Tags:["${NS}.pulse"]}`,
  every(`${NS}:pulses`, 1),
].join("\n"));

// Runs every tick only while a marker exists.
await emit(`${NS}/function/pulses.mcfunction`, [
  `execute as @e[type=minecraft:marker,tag=${NS}.pulse] at @s run function ${NS}:pulse`,
  `execute if entity @e[type=minecraft:marker,tag=${NS}.pulse] run ${every(`${NS}:pulses`, 1)}`,
].join("\n"));

// Leaf distance updates one block per tick after a log goes, so several pulses catch it all.
await emit(`${NS}/function/pulse.mcfunction`, [
  `scoreboard players add @s ${NS}.timer 1`,
  ...pulseTicks.map((t) => `execute if score @s ${NS}.timer matches ${t} run function ${NS}:decay`),
  `execute if score @s ${NS}.timer matches ${lastPulse}.. run kill @s`,
].join("\n"));

await emit(
  `${NS}/function/decay.mcfunction`,
  `fill ~-${r} ~-${r} ~-${r} ~${r} ~${r + 4} ~${r} minecraft:air replace #minecraft:leaves[persistent=false,distance=7] destroy`,
);

console.log("Generated fast_leaf_decay.");
