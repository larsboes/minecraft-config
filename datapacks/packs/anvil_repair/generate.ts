#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and the data/ tree for the anvil_repair pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";
import { ANVIL_REPAIR_SLOTS } from "./anvil_repair.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Endless Anvil Repairs — automatically resets repair penalty costs on inventory items");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

// Emit advancement
// Horizon's repair_cost range also matches plain items. Filter the actual slots instead.
const advancementObj = {
  criteria: { changed: { trigger: "minecraft:inventory_changed" } },
  rewards: { function: "anvil_repair:reset" },
};

await emit("anvil_repair/advancement/inventory_changed.json", advancementObj);

// Emit reset function
const functionLines: string[] = [];
for (const slot of ANVIL_REPAIR_SLOTS) {
  functionLines.push(
    `execute if items entity @s ${slot} *[!minecraft:repair_cost=0] run item modify entity @s ${slot} {"type":"minecraft:set_components","components":{"minecraft:repair_cost":0}}`
  );
}
functionLines.push("advancement revoke @s only anvil_repair:inventory_changed");

await emit("anvil_repair/function/reset.mcfunction", functionLines.join("\n"));

console.log("Generated anvil_repair pack files successfully.");
