#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for silk_spawners pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";
import { SILK_BLOCKS } from "./silk_spawners.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Silk Touch Spawners — Pick up Spawners and Budding Amethyst blocks intact using Silk Touch");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

let count = 0;

for (const b of SILK_BLOCKS) {
  const lootObj = {
    type: "minecraft:block",
    pools: [
      {
        rolls: 1,
        entries: [
          {
            type: "minecraft:item",
            name: b.item,
            condition: {
                type: "minecraft:match_tool",
                predicate: {
                  predicates: {
                    "minecraft:enchantments": [
                      {
                        enchantments: "minecraft:silk_touch",
                        levels: {
                          min: 1
                        }
                      }
                    ]
                  }
                }
              }
          }
        ]
      }
    ]
  };

  await emit(`minecraft/loot_table/blocks/${b.block}.json`, lootObj);
  count++;
}

console.log(`Generated ${count} silk_spawners block loot tables successfully.`);
