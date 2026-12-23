#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and the data/ tree from cooking.manifest.ts.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";
import { DISHES, type FoodRecipe } from "./cooking.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

const readableId = (id: string) =>
  id.replace(/^minecraft:/, "").replaceAll("_", " ");

function ingredientNames(dish: FoodRecipe) {
  const ingredients = dish.type === "crafting_shaped"
    ? Object.values(dish.key ?? {})
    : (dish.ingredients ?? []).flat();
  return [...new Set(ingredients)].map(readableId).join(", ");
}

const methodName = (type: FoodRecipe["type"]) => ({
  crafting_shapeless: "Crafting table, shapeless",
  crafting_shaped: "Crafting table, shaped",
  smelting: "Furnace",
  campfire_cooking: "Campfire",
})[type];

// Emit pack.mcmeta
const meta = createPackMeta("Native Minecraft cooking recipes with Matcha-inspired potion effects & hunger preservation");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

let count = 0;

for (const dish of DISHES) {
  const components: Record<string, unknown> = {
    "minecraft:item_name": {
      text: dish.result.itemName,
      color: dish.result.itemColor || "gold",
      italic: false
    },
    "minecraft:lore": dish.result.lore.map((l) => ({
      text: l.text,
      color: l.color,
      italic: false
    })),
    "minecraft:food": {
      nutrition: dish.result.nutrition,
      saturation: dish.result.saturation,
      can_always_eat: dish.result.canAlwaysEat ?? false
    },
    "minecraft:consumable": {
      on_consume_effects: dish.result.onConsumeEffects,
      ...(dish.result.consumeSeconds !== undefined && { consume_seconds: dish.result.consumeSeconds }),
      ...(dish.result.animation !== undefined && { animation: dish.result.animation }),
      ...(dish.result.sound !== undefined && { sound: dish.result.sound })
    }
  };

  if (dish.result.useRemainder) {
    components["minecraft:use_remainder"] = {
      id: dish.result.useRemainder
    };
  }

  const resultObj: Record<string, unknown> = {
    id: dish.result.id,
    components
  };

  if (dish.result.count && dish.result.count > 1) {
    resultObj.count = dish.result.count;
  }

  let recipeBody: Record<string, unknown>;

  if (dish.type === "crafting_shapeless") {
    recipeBody = {
      type: `minecraft:${dish.type}`,
      category: "misc",
      ingredients: dish.ingredients,
      result: resultObj
    };
  } else if (dish.type === "crafting_shaped") {
    recipeBody = {
      type: `minecraft:${dish.type}`,
      category: "misc",
      pattern: dish.pattern,
      key: dish.key,
      result: resultObj
    };
  } else {
    // smelting / campfire_cooking
    recipeBody = {
      type: `minecraft:${dish.type}`,
      category: "food",
      cookingtime: dish.cookingtime || 200,
      experience: dish.experience || 0.35,
      ingredient: dish.ingredients && dish.ingredients.length === 1 ? dish.ingredients[0] : dish.ingredients,
      result: resultObj
    };
  }

  await emit(`cooking/recipe/${dish.id}.json`, recipeBody);
  count++;
}

// Generate Grand Cookbook Dialog UI
const cookbookDialog = {
  type: "minecraft:multi_action",
  title: { text: "Grand Cookbook & Delicacies", color: "gold" },
  columns: 1,
  can_close_with_escape: true,
  actions: DISHES.map((d) => ({
    label: { text: d.result.itemName, color: d.result.itemColor || "yellow" },
    tooltip: { text: `Nutrition: +${d.result.nutrition}`, color: "gray" },
    width: 280,
    action: { type: "minecraft:show_dialog", dialog: `cooking:dish/${d.id}` }
  }))
};

await emit("cooking/dialog/cookbook.json", cookbookDialog);

for (const dish of DISHES) {
  const details = [
    `Method: ${methodName(dish.type)}`,
    `Ingredients: ${ingredientNames(dish)}`,
    `Nutrition: ${dish.result.nutrition}`,
    `Saturation: ${dish.result.saturation}`,
    "",
    ...dish.result.lore.map((line) => line.text),
  ].join("\n");

  await emit(`cooking/dialog/dish/${dish.id}.json`, {
    type: "minecraft:notice",
    title: { text: dish.result.itemName, color: dish.result.itemColor || "yellow" },
    body: {
      type: "minecraft:plain_message",
      contents: { text: details, color: "gray" },
      width: 300,
    },
    can_close_with_escape: true,
    action: {
      label: { text: "< Back to cookbook", color: "aqua" },
      width: 280,
      action: { type: "minecraft:show_dialog", dialog: "cooking:cookbook" },
    },
  });
}

console.log(`Generated ${count} cooking recipe files, cookbook dialog, and pack.mcmeta.`);
