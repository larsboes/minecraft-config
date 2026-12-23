#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for piglin_bartering pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";
import { BARTER_TRADES } from "./piglin_bartering.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Piglin Bartering Rebalance — High-value Nether exploration & crafting barter pool");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

const entries = BARTER_TRADES.map((trade) => ({
  type: "minecraft:item",
  name: trade.name,
  weight: trade.weight,
  modifier: {
    type: "minecraft:set_count",
    count: {
      type: "minecraft:uniform",
      min: trade.min || 1,
      max: trade.max || 1
    }
  }
}));

const barterLoot = {
  type: "minecraft:barter",
  pools: [
    {
      rolls: 1,
      entries
    }
  ]
};

await emit("minecraft/loot_table/gameplay/piglin_bartering.json", barterLoot);

console.log("Generated piglin_bartering loot table successfully.");
