#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for disc_crafting pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";
import { DISC_RECIPES } from "./disc_crafting.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Disc Crafting — Craft rare music discs using disc fragments and amethyst shards");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

let count = 0;

for (const d of DISC_RECIPES) {
  const recipeObj = {
    type: "minecraft:crafting_shapeless",
    category: "misc",
    ingredients: d.ingredients,
    result: {
      id: d.result,
      count: 1
    }
  };

  await emit(`disc_crafting/recipe/${d.id}.json`, recipeObj);
  count++;
}

console.log(`Generated ${count} disc_crafting recipes successfully.`);
