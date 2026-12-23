#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for tide_fishing pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Tide Fishing Overhaul — Enhanced ocean treasure catches and rare fishing loot");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

// Fishing treasure loot table override
const fishingTreasure = {
  type: "minecraft:fishing",
  pools: [
    {
      rolls: 1,
      entries: [
        {
          type: "minecraft:item",
          name: "minecraft:nautilus_shell",
          weight: 15
        },
        {
          type: "minecraft:item",
          name: "minecraft:heart_of_the_sea",
          weight: 3
        },
        {
          type: "minecraft:item",
          name: "minecraft:prismarine_crystals",
          weight: 20
        },
        {
          type: "minecraft:item",
          name: "minecraft:enchanted_book",
          weight: 10
        },
        {
          type: "minecraft:item",
          name: "minecraft:saddle",
          weight: 10
        },
        {
          type: "minecraft:item",
          name: "minecraft:name_tag",
          weight: 15
        }
      ]
    }
  ]
};

await emit("minecraft/loot_table/gameplay/fishing/treasure.json", fishingTreasure);

console.log("Generated tide_fishing pack files successfully.");
