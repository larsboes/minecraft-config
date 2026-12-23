#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for smithing_recycling pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";
import { RECYCLING_ITEMS } from "./smithing_recycling.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Smithing Recycling — Recycle damaged tools and armor back into ingots and diamonds");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

let count = 0;

for (const r of RECYCLING_ITEMS) {
  const recipeObj = {
    type: "minecraft:smelting",
    category: "misc",
    ingredient: r.gear,
    result: {
      id: r.result,
      count: r.count
    },
    experience: 0.1,
    cookingtime: 200
  };

  await emit(`smithing_recycling/recipe/recycle_${r.id}.json`, recipeObj);
  count++;
}

console.log(`Generated ${count} smithing_recycling recipes successfully.`);
