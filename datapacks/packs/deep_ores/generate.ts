#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for deep_ores pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";
import { DEEPSLATE_ORES } from "./deep_ores.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Deepslate Ore Fortune Bonus — Increased raw ore yield for deep underground mining");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

let count = 0;

for (const o of DEEPSLATE_ORES) {
  const lootObj = {
    type: "minecraft:block",
    pools: [
      {
        rolls: 1,
        entries: [
          {
            type: "minecraft:item",
            name: o.drop,
            modifier: [
              {
                type: "minecraft:set_count",
                count: {
                  type: "minecraft:uniform",
                  min: o.min,
                  max: o.max
                }
              },
              {
                type: "minecraft:apply_bonus",
                enchantment: "minecraft:fortune",
                formula: "minecraft:ore_drops"
              }
            ]
          }
        ]
      }
    ]
  };

  await emit(`minecraft/loot_table/blocks/${o.block}.json`, lootObj);
  count++;
}

console.log(`Generated ${count} deepslate ore loot tables successfully.`);
