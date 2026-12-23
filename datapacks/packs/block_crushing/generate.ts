#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for block_crushing pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";
import { CRUSHING_RECIPES } from "./block_crushing.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Block Crushing — Cobblestone to Gravel to Sand and block crushing recipes in Stonecutter");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

let count = 0;

for (const r of CRUSHING_RECIPES) {
  const recipeObj = {
    type: "minecraft:stonecutting",
    ingredient: r.ingredient,
    result: {
      id: r.result,
      count: r.count
    }
  };

  await emit(`block_crushing/recipe/${r.id}.json`, recipeObj);
  count++;
}

console.log(`Generated ${count} block_crushing stonecutter recipes successfully.`);
