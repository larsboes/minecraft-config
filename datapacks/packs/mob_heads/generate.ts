#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for mob_heads pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";
import { MOB_HEADS } from "./mob_heads.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Mob Heads — Rare collectible mob head drops upon mob slay");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

let count = 0;

for (const head of MOB_HEADS) {
  const lootObj = {
    type: "minecraft:entity",
    pools: [
      {
        rolls: 1,
        bonus_rolls: 0,
        entries: [
          {
            type: "minecraft:item",
            name: head.headItem,
            condition: {
              type: "minecraft:random_chance",
              chance: head.chance
            }
          }
        ]
      }
    ]
  };

  await emit(`minecraft/loot_table/entities/${head.mob}.json`, lootObj);
  count++;
}

console.log(`Generated ${count} mob head loot tables successfully.`);
