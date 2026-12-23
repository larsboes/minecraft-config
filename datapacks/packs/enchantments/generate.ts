#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for enchantments pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";
import { CUSTOM_ENCHANTMENTS } from "./enchantments.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Custom Enchantments — Reach, Haste, Bloodrage, Riposte & Freezing Protection");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

let count = 0;

for (const ench of CUSTOM_ENCHANTMENTS) {
  const enchObj = {
    description: {
      text: ench.name
    },
    supported_items: ench.supportedItems,
    weight: ench.weight,
    max_level: ench.maxLevel,
    min_cost: {
      base: ench.minCost.base,
      per_level_above_first: ench.minCost.perLevelAboveFirst
    },
    max_cost: {
      base: ench.maxCost.base,
      per_level_above_first: ench.maxCost.perLevelAboveFirst
    },
    anvil_cost: ench.anvilCost,
    slots: ench.slots,
    effects: ench.effects
  };

  await emit(`enchantments/enchantment/${ench.id}.json`, enchObj);
  count++;
}

console.log(`Generated ${count} custom enchantment definitions successfully.`);
