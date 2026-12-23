#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for rotten_farming pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Rotten Farming — Smelt or campfire cook rotten flesh into leather, and craft bone meal");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

// 1. Smelting Rotten Flesh to Leather
const smelting = {
  type: "minecraft:smelting",
  category: "misc",
  ingredient: "minecraft:rotten_flesh",
  result: {
    id: "minecraft:leather",
    count: 1
  },
  experience: 0.1,
  cookingtime: 200
};

// 2. Campfire cooking Rotten Flesh to Leather
const campfire = {
  type: "minecraft:campfire_cooking",
  category: "food",
  ingredient: "minecraft:rotten_flesh",
  result: {
    id: "minecraft:leather",
    count: 1
  },
  experience: 0.1,
  cookingtime: 600
};

// 3. Crafting 4 Rotten Flesh to 1 Bone Meal
const boneMeal = {
  type: "minecraft:crafting_shapeless",
  category: "misc",
  ingredients: [
    "minecraft:rotten_flesh",
    "minecraft:rotten_flesh",
    "minecraft:rotten_flesh",
    "minecraft:rotten_flesh"
  ],
  result: {
    id: "minecraft:bone_meal",
    count: 1
  }
};

await emit("rotten_farming/recipe/leather_from_smelting.json", smelting);
await emit("rotten_farming/recipe/leather_from_campfire.json", campfire);
await emit("rotten_farming/recipe/bone_meal_from_rotten_flesh.json", boneMeal);

console.log("Generated rotten_farming recipes successfully.");
