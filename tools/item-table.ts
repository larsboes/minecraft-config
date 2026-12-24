#!/usr/bin/env bun
/**
 * Writes datapacks/lib/items.generated.ts: every item a survival player can hold, with its English
 * name, the sprite that draws it as an inline text icon, and the vanilla item tags it is in.
 *
 * Usage: bun tools/item-table.ts
 *
 * Reads the 26.4.1 client jar that Horizon's launcher keeps (item and model definitions, en_us.json)
 * and the extracted vanilla data in .local/vanilla/26.4.1 (item tags; tools/upgrade-26.3/fetch-vanilla.sh).
 * The result is committed, so building the packs never needs either.
 *
 * Sprites: an item model gives its `layer0`; a block model its side texture (side, all, texture,
 * front, cross, particle); a special model (chest, bed, shulker box) its base model's texture.
 */

import { $ } from "bun";
import { existsSync, mkdirSync, readdirSync, readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const ROOT = join(import.meta.dir, "..");
const JAR = `${process.env.HOME}/Library/Application Support/horizon-launcher/minecraft/versions/26.4.1/26.4.1.jar`;
const OUT_DIR = join(ROOT, ".local/client/26.4.1");
const ASSETS = join(OUT_DIR, "assets/minecraft");
const TAGS = join(ROOT, ".local/vanilla/26.4.1/data/minecraft/tags/item");
const TARGET = join(ROOT, "datapacks/lib/items.generated.ts");

if (!existsSync(join(ASSETS, "lang/en_us.json"))) {
  mkdirSync(OUT_DIR, { recursive: true });
  await $`unzip -o -q ${JAR} ${"assets/minecraft/items/*"} ${"assets/minecraft/models/*"} ${"assets/minecraft/lang/en_us.json"} -d ${OUT_DIR}`;
}
if (!existsSync(TAGS)) throw new Error(`No vanilla tags at ${TAGS}: run tools/upgrade-26.3/fetch-vanilla.sh`);

const readJson = (path: string): any => JSON.parse(readFileSync(path, "utf8"));
const strip = (id: string) => id.replace(/^minecraft:/, "");
const lang: Record<string, string> = readJson(join(ASSETS, "lang/en_us.json"));

/** Not obtainable in survival, or only an operator tool. */
const EXCLUDED = /(_spawn_egg$|^command_block|command_block_minecart$|^structure_|^jigsaw$|^barrier$|^light$|^debug_stick$|^knowledge_book$|^test_|^air$|^petrified_oak_slab$|^bedrock$|^end_portal_frame$|^reinforced_deepslate$|^farmland$|^dirt_path$|^frogspawn$|^budding_amethyst$|^trial_spawner$|^vault$|^spawner$)/;

/** The first plain or special model an item definition points at. */
function firstModel(node: any): string | undefined {
  if (!node || typeof node !== "object") return undefined;
  if (node.type?.endsWith("model") && typeof node.model === "string") return node.model;
  if (node.type?.endsWith("special") && typeof node.base === "string") return node.base;
  for (const key of ["model", "fallback", "on_false", "on_true", "cases", "entries", "models"]) {
    const value = node[key];
    for (const entry of Array.isArray(value) ? value : [value]) {
      const found = firstModel(typeof entry?.model === "object" ? entry.model : entry);
      if (found) return found;
    }
  }
  return undefined;
}

const PREFERRED = ["layer0", "side", "all", "texture", "front", "cross", "particle"];
function spriteOf(item: string): string | undefined {
  let model = firstModel(readJson(join(ASSETS, "items", `${item}.json`)).model);
  for (let depth = 0; depth < 6 && model; depth++) {
    const path = join(ASSETS, "models", `${strip(model)}.json`);
    if (!existsSync(path)) return undefined;
    const data = readJson(path);
    const textures = data.textures ?? {};
    for (const key of PREFERRED) {
      // A texture is a sprite id, or an object with `sprite` and render options.
      const value = typeof textures[key] === "object" ? textures[key]?.sprite : textures[key];
      if (typeof value === "string" && !value.startsWith("#")) return strip(value);
    }
    // Walls, carpets, glazed terracotta: the texture key is the block's own (wall, wool, pattern).
    for (const raw of Object.values(textures)) {
      const value = typeof raw === "object" ? (raw as any)?.sprite : raw;
      if (typeof value === "string" && !value.startsWith("#")) return strip(value);
    }
    model = data.parent;
  }
  return undefined;
}

// Tag membership, with nested #tags resolved.
const tagFiles = readdirSync(TAGS).filter((f) => f.endsWith(".json"));
const tagCache = new Map<string, Set<string>>();
function tagItems(tag: string): Set<string> {
  if (tagCache.has(tag)) return tagCache.get(tag)!;
  const out = new Set<string>();
  tagCache.set(tag, out);
  const file = join(TAGS, `${tag}.json`);
  if (!existsSync(file)) return out;
  for (const value of readJson(file).values) {
    const id = typeof value === "string" ? value : value.id;
    if (id.startsWith("#")) for (const i of tagItems(strip(id.slice(1)))) out.add(i);
    else out.add(strip(id));
  }
  return out;
}
const tagsOf = new Map<string, string[]>();
for (const file of tagFiles) {
  const tag = file.replace(/\.json$/, "");
  for (const item of tagItems(tag)) tagsOf.set(item, [...(tagsOf.get(item) ?? []), tag]);
}

const rows: string[] = [];
const noSprite: string[] = [];
for (const file of readdirSync(join(ASSETS, "items")).sort()) {
  const item = file.replace(/\.json$/, "");
  if (EXCLUDED.test(item)) continue;
  const label = lang[`item.minecraft.${item}`] ?? lang[`block.minecraft.${item}`];
  // A bed's model draws planks; its wool colour is the better icon.
  const sprite = item.endsWith("_bed") ? `block/${item.replace(/_bed$/, "_wool")}` : spriteOf(item);
  if (!label || !sprite) {
    noSprite.push(item);
    continue;
  }
  rows.push(`  [${JSON.stringify(item)}, ${JSON.stringify(label)}, ${JSON.stringify(sprite)}, ${JSON.stringify((tagsOf.get(item) ?? []).sort())}],`);
}

writeFileSync(
  TARGET,
  [
    "// Generated by tools/item-table.ts from the 26.4.1 client jar and vanilla tags. Do not edit.",
    "/** [item id without namespace, English name, blocks-atlas sprite for an inline icon, vanilla item tags]. */",
    "export const ITEM_TABLE: [string, string, string, string[]][] = [",
    ...rows,
    "];",
    "",
    "/** Item id to its inline-icon sprite. */",
    "export const SPRITES: Record<string, string> = Object.fromEntries(ITEM_TABLE.map(([item, , sprite]) => [item, sprite]));",
    "",
  ].join("\n"),
);
console.log(`Wrote ${rows.length} items to ${TARGET}. Without a name or sprite: ${noSprite.join(", ") || "none"}`);
