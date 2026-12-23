#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for block_deconstruction pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";
import { DECONSTRUCT_RECIPES } from "./block_deconstruction.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Block Deconstruction — Deconstruct blocks back into items in Stonecutter & Crafting grid");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

let count = 0;

for (const r of DECONSTRUCT_RECIPES) {
  // Stonecutter recipe
  const stonecutterObj = {
    type: "minecraft:stonecutting",
    ingredient: r.ingredient,
    result: {
      id: r.result,
      count: r.count
    }
  };

  // Crafting shapeless recipe
  const craftingObj = {
    type: "minecraft:crafting_shapeless",
    category: "misc",
    ingredients: [r.ingredient],
    result: {
      id: r.result,
      count: r.count
    }
  };

  await emit(`block_deconstruction/recipe/stonecutter_${r.id}.json`, stonecutterObj);
  await emit(`block_deconstruction/recipe/crafting_${r.id}.json`, craftingObj);
  count += 2;
}

console.log(`Generated ${count} block_deconstruction recipes successfully.`);
