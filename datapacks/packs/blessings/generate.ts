#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for blessings pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";
import { BLESSINGS } from "./blessings.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

const readableId = (id: string) =>
  id.replace(/^minecraft:/, "").replaceAll("_", " ");

// Emit pack.mcmeta
const meta = createPackMeta("Mythological Blessing Books — craftable multi-enchantment relic books");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

let count = 0;

for (const blessing of BLESSINGS) {
  const recipeObj = {
    type: "minecraft:crafting_shapeless",
    category: "equipment",
    ingredients: blessing.ingredients,
    result: {
      id: "minecraft:enchanted_book",
      count: 1,
      components: {
        "minecraft:item_name": {
          text: blessing.name,
          color: "gold",
          italic: false
        },
        "minecraft:lore": [
          {
            text: blessing.loreText,
            color: blessing.loreColor,
            italic: false
          }
        ],
        "minecraft:rarity": blessing.rarity,
        "minecraft:stored_enchantments": blessing.enchantments
      }
    }
  };

  await emit(`blessings/recipe/${blessing.id}.json`, recipeObj);
  count++;
}

// Generate Relic Books Dialog UI
const blessingsDialog = {
  type: "minecraft:multi_action",
  title: { text: "Mythological Relic Books", color: "gold" },
  columns: 1,
  can_close_with_escape: true,
  actions: BLESSINGS.map((b) => ({
    label: { text: b.name, color: "gold" },
    tooltip: { text: b.loreText, color: b.loreColor },
    width: 280,
    action: { type: "minecraft:show_dialog", dialog: `blessings:book/${b.id}` }
  }))
};

await emit("blessings/dialog/menu.json", blessingsDialog);

for (const blessing of BLESSINGS) {
  const enchantments = Object.entries(blessing.enchantments)
    .map(([id, level]) => `${readableId(id)} ${level}`)
    .join(", ");
  const details = [
    blessing.loreText,
    "",
    `Enchantments: ${enchantments}`,
    `Ingredients: ${blessing.ingredients.map(readableId).join(", ")}`,
  ].join("\n");

  await emit(`blessings/dialog/book/${blessing.id}.json`, {
    type: "minecraft:notice",
    title: { text: blessing.name, color: "gold" },
    body: {
      type: "minecraft:plain_message",
      contents: { text: details, color: blessing.loreColor },
      width: 300,
    },
    can_close_with_escape: true,
    action: {
      label: { text: "< Back to relic books", color: "aqua" },
      width: 280,
      action: { type: "minecraft:show_dialog", dialog: "blessings:menu" },
    },
  });
}

console.log(`Generated ${count} blessing book recipe files, blessings dialog, and pack.mcmeta.`);
