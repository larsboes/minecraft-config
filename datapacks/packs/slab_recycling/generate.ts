#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for slab_recycling pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";
import { SLAB_PAIRS } from "./slab_recycling.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Slab Recycling — Combine 2 slabs back into 1 full block in crafting grid");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

let count = 0;

for (const pair of SLAB_PAIRS) {
  const recipeObj = {
    type: "minecraft:crafting_shapeless",
    category: "building",
    ingredients: [
      `minecraft:${pair.slab}`,
      `minecraft:${pair.slab}`
    ],
    result: {
      id: `minecraft:${pair.block}`,
      count: 1
    }
  };

  await emit(`slab_recycling/recipe/${pair.block}_from_slabs.json`, recipeObj);
  count++;
}

console.log(`Generated ${count} slab_recycling recipes successfully.`);
