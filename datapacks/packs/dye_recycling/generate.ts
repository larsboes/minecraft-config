#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for dye_recycling pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";
import { DYE_TYPES, DYED_CATEGORIES } from "./dye_recycling.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Dye Recycling — Wash dyed blocks with water buckets and un-dye terracotta in stonecutter");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

let count = 0;

// 1. Un-dyeing crafting recipes (Dyed Block + Water Bucket -> Un-dyed Block)
for (const cat of DYED_CATEGORIES) {
  for (const color of DYE_TYPES) {
    const item = cat.prefix === "wool" ? `minecraft:${color}_wool` : `minecraft:${color}_${cat.prefix}`;
    if (item === cat.base) continue;

    const recipeObj = {
      type: "minecraft:crafting_shapeless",
      category: "misc",
      ingredients: [
        item,
        "minecraft:water_bucket"
      ],
      result: {
        id: cat.base,
        count: 1
      }
    };

    await emit(`dye_recycling/recipe/undye_${color}_${cat.prefix}.json`, recipeObj);
    count++;
  }
}

// 2. Terracotta to 4 Clay Balls in Stonecutter
const terracottaToClay = {
  type: "minecraft:stonecutting",
  ingredient: "minecraft:terracotta",
  result: {
    id: "minecraft:clay_ball",
    count: 4
  }
};

await emit("dye_recycling/recipe/clay_from_terracotta.json", terracottaToClay);
count++;

console.log(`Generated ${count} dye_recycling recipes successfully.`);
