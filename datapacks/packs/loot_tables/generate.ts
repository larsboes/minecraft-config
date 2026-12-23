#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for loot_tables pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";
import { LOOT_TABLES } from "./loot_tables.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Structure & Mob Drop Rebalance — Elder Guardian, Shulkers & Desert Wells loot enhancement");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

let count = 0;

for (const entry of LOOT_TABLES) {
  // Strip "minecraft/loot_table/" prefix for emit relPath
  const relPath = entry.path.replace("minecraft/loot_table/", "minecraft/loot_table/");
  await emit(relPath, entry.content);
  count++;
}

console.log(`Generated ${count} loot table override files successfully.`);
