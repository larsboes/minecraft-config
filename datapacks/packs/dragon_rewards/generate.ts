#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for dragon_rewards pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Dragon Rewards — Ender Dragon re-fight drops Dragon Egg + Elytra for multiplayer progression");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

// Ender Dragon loot table
const dragonLoot = {
  type: "minecraft:entity",
  pools: [
    {
      rolls: 1,
      entries: [
        {
          type: "minecraft:item",
          name: "minecraft:dragon_egg"
        }
      ]
    },
    {
      rolls: 1,
      entries: [
        {
          type: "minecraft:item",
          name: "minecraft:elytra"
        }
      ]
    }
  ]
};

await emit("minecraft/loot_table/entities/ender_dragon.json", dragonLoot);

console.log("Generated dragon_rewards pack files successfully.");
