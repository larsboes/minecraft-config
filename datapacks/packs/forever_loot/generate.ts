#!/usr/bin/env bun
// Mob drops in structure chests and a wider wandering-trader stock, after Matcha Flavoured.
//
// Chest overrides need the player's own 26.4.1 tables. Trades work without a jar.
// Set MINECRAFT_26_4_1_JAR to an absolute path for local chest generation.
import { $ } from "bun";
import { writeFile } from "node:fs/promises";
import { join } from "node:path";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";

const root = new URL(".", import.meta.url).pathname;
const JAR = process.env.MINECRAFT_26_4_1_JAR;

type Drop = [item: string, min: number, max: number, weight: number];
type Theme = { rolls: [number, number]; empty: number; drops: Drop[] };

// Every table here is free of other overrides: `loot_tables` owns jungle_temple, Dungeons and Taverns
// owns the mansion, fortress, jungle and swamp village tables. Dungeons and Taverns dungeons pull in
// simple_dungeon, and Towns and Towers outposts use pillager_outpost, so both inherit the extra pool.
const THEMES: Record<string, Theme> = {
  // Vanilla dungeons already drop bone, gunpowder, rotten flesh and string: add the drops they lack.
  dungeon: { rolls: [1, 1], empty: 25, drops: [
    ["spider_eye", 1, 2, 12], ["feather", 2, 5, 12], ["slime_ball", 1, 2, 8], ["phantom_membrane", 1, 1, 3],
    ["ender_pearl", 1, 1, 2],
  ] },
  crypt: { rolls: [1, 2], empty: 20, drops: [
    ["bone", 2, 5, 20], ["rotten_flesh", 2, 6, 15], ["string", 2, 5, 15], ["gunpowder", 1, 3, 10],
    ["spider_eye", 1, 2, 8],
  ] },
  mine: { rolls: [1, 2], empty: 20, drops: [
    ["string", 2, 6, 20], ["bone", 2, 4, 15], ["gunpowder", 1, 3, 12], ["spider_eye", 1, 2, 8],
    ["glow_ink_sac", 1, 2, 5],
  ] },
  raider: { rolls: [1, 2], empty: 15, drops: [
    ["feather", 2, 6, 15], ["leather", 1, 3, 12], ["string", 2, 5, 12], ["gunpowder", 1, 3, 10],
    ["bone", 1, 4, 10],
  ] },
  sea: { rolls: [1, 2], empty: 15, drops: [
    ["ink_sac", 1, 4, 15], ["bone", 1, 4, 12], ["glow_ink_sac", 1, 2, 6], ["prismarine_crystals", 1, 2, 4],
  ] },
  camp: { rolls: [1, 1], empty: 20, drops: [
    ["leather", 1, 3, 15], ["feather", 2, 5, 15], ["rabbit_hide", 1, 3, 10], ["string", 1, 4, 10],
  ] },
};

// Desert pyramids and abandoned camps already hold mob drops, so they stay vanilla.
const TABLES: Record<string, keyof typeof THEMES> = {
  simple_dungeon: "dungeon",
  stronghold_corridor: "crypt",
  abandoned_mineshaft: "mine",
  pillager_outpost: "raider",
  shipwreck_supply: "sea",
  igloo_chest: "camp",
};

const vanilla: Record<string, { pools: object[] }> = {};
if (JAR) {
  const version = JSON.parse(await $`unzip -p ${JAR} version.json`.text());
  if (version.id !== "26.4.1") throw new Error("MINECRAFT_26_4_1_JAR must point to the 26.4.1 game jar.");
  for (const table of Object.keys(TABLES)) {
    vanilla[table] = JSON.parse(await $`unzip -p ${JAR} data/minecraft/loot_table/chests/${table}.json`.text());
  }
}
const { clean, emit } = createEmitter(root);
await clean();
await writeFile(join(root, "pack.mcmeta"), JSON.stringify(createPackMeta("Forever Loot — mob drops in chests, a wider trader stock"), null, 2) + "\n");

const mc = (id: string) => "minecraft:" + id;
const uniform = (min: number, max: number) => ({ type: mc("uniform"), min, max });

function pool({ rolls, empty, drops }: Theme) {
  return {
    rolls: rolls[0] === rolls[1] ? rolls[0] : uniform(...rolls),
    entries: [
      { type: mc("empty"), weight: empty },
      ...drops.map(([item, min, max, weight]) => ({
        type: mc("item"), name: mc(item), weight,
        ...(max > 1 && { modifier: { type: mc("set_count"), count: min === max ? min : uniform(min, max) } }),
      })),
    ],
  };
}

for (const [table, theme] of Object.entries(TABLES)) {
  const base = vanilla[table];
  if (!base) continue;
  await emit(`minecraft/loot_table/chests/${table}.json`, { ...base, pools: [...base.pools, pool(THEMES[theme])] });
}

// [id, gives, gives count, wants, wants count, max uses]. The trader shows 5 common, 2 uncommon and
// 2 buying offers drawn from each tag, so these widen the draw without adding offers.
type Trade = [id: string, gives: string, givesCount: number, wants: string, wantsCount: number, maxUses: number];
const TRADES: Record<"common" | "uncommon" | "buying", Trade[]> = {
  common: [
    ["emerald_leather", "leather", 3, "emerald", 1, 4],
    ["emerald_string", "string", 6, "emerald", 1, 4],
    ["emerald_feather", "feather", 6, "emerald", 1, 4],
  ],
  uncommon: [
    ["emerald_name_tag", "name_tag", 1, "emerald", 5, 2],
    ["emerald_saddle", "saddle", 1, "emerald", 6, 1],
    ["emerald_ender_pearl", "ender_pearl", 1, "emerald", 4, 2],
  ],
  buying: [
    ["rotten_flesh_emerald", "emerald", 1, "rotten_flesh", 24, 4],
    ["bone_emerald", "emerald", 1, "bone", 16, 4],
    ["spider_eye_emerald", "emerald", 1, "spider_eye", 8, 4],
  ],
};
const stack = (id: string, count: number) => (count === 1 ? { id: mc(id) } : { count, id: mc(id) });
for (const [tier, trades] of Object.entries(TRADES)) {
  for (const [id, gives, givesCount, wants, wantsCount, max_uses] of trades) {
    await emit(`forever_loot/villager_trade/wandering_trader/${id}.json`, {
      gives: stack(gives, givesCount), max_uses, reputation_discount: 0.05, wants: stack(wants, wantsCount),
    });
  }
  await emit(`minecraft/tags/villager_trade/wandering_trader/${tier}.json`, {
    values: trades.map(([id]) => `forever_loot:wandering_trader/${id}`),
  });
}

console.log(`Generated ${Object.keys(vanilla).length} chest tables and ${Object.values(TRADES).flat().length} trades.`);
