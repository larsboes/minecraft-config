#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for archaeology_plus pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";
import { ARCH_SITES } from "./archaeology_plus.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Archaeology Plus — Suspicious Sand & Gravel brushing loot table overhaul");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

let count = 0;

for (const site of ARCH_SITES) {
  const entries = site.items.map((item) => ({
    type: "minecraft:item",
    name: item.name,
    weight: item.weight
  }));

  const lootObj = {
    type: "minecraft:archaeology",
    pools: [
      {
        rolls: 1,
        entries
      }
    ]
  };

  await emit(`minecraft/loot_table/archaeology/${site.id}.json`, lootObj);
  count++;
}

console.log(`Generated ${count} archaeology loot tables successfully.`);
