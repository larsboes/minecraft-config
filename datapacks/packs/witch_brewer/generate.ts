#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for witch_brewer pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";
import { BREWER_MOBS } from "./witch_brewer.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Witch Brewer & Mob Drop Overhaul — Brewing ingredients & reagent mob drops");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

let count = 0;

for (const b of BREWER_MOBS) {
  const entries = b.items.map((item) => ({
    type: "minecraft:item",
    name: item.name,
    weight: item.weight,
    modifier: {
      type: "minecraft:set_count",
      count: {
        type: "minecraft:uniform",
        min: item.min || 1,
        max: item.max || 1
      }
    }
  }));

  const lootObj = {
    type: "minecraft:entity",
    pools: [
      {
        rolls: {
          type: "minecraft:uniform",
          min: 1,
          max: 3
        },
        entries
      }
    ]
  };

  await emit(`minecraft/loot_table/entities/${b.mob}.json`, lootObj);
  count++;
}

console.log(`Generated ${count} witch_brewer mob drop loot tables successfully.`);
