#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for stonecutter pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";
import { STONECUTTER_RECIPES } from "./stonecutter.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Stonecutter Everything — wood cutting, block recycling & stonecutter shortcuts");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

let count = 0;

for (const recipe of STONECUTTER_RECIPES) {
  const body = {
    type: "minecraft:stonecutting",
    ingredient: recipe.ingredient,
    result: {
      id: recipe.result,
      count: recipe.count
    }
  };

  await emit(`stonecutter/recipe/${recipe.id}.json`, body);
  count++;
}

console.log(`Generated ${count} stonecutter recipe files successfully.`);
