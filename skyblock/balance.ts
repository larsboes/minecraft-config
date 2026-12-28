/**
 * What each tree gives, and what its sapling costs, from the tables of trees.ts and gear.ts.
 * Usage: bun skyblock/balance.ts. It fails when a tree is out of line for its tier.
 */
import { SOILS } from "./extras.ts";
import { LEAVES, POT_RANKS, potYields, topSpeed, TICKS_PER_HOUR } from "./gear.ts";
import { TIERS, TREES, type Tree } from "./trees.ts";

/** How many of a tree's drop one ring item takes, where it is not one for one. */
const MADE_OF: Record<string, [drop: string, count: number]> = {
  "minecraft:copper_ingot": ["minecraft:raw_copper", 1],
  "minecraft:iron_ingot": ["minecraft:raw_iron", 1],
  "minecraft:gold_ingot": ["minecraft:raw_gold", 1],
  "mekanism:ingot_osmium": ["mekanism:raw_osmium", 1],
  "mekanism:ingot_tin": ["mekanism:raw_tin", 1],
  "mekanism:ingot_lead": ["mekanism:raw_lead", 1],
  "minecraft:lapis_block": ["minecraft:lapis_lazuli", 9],
  "minecraft:coal_block": ["minecraft:coal", 9],
  "minecraft:amethyst_block": ["minecraft:amethyst_shard", 4],
  "minecraft:packed_ice": ["minecraft:ice", 9],
  "minecraft:netherite_ingot": ["minecraft:netherite_scrap", 4],
  "minecraft:popped_chorus_fruit": ["minecraft:chorus_fruit", 1],
};
/** Trees of the ring's resource to grow for one sapling, at most. By the tier of the new tree. */
const MOST_TREES: Record<number, number> = { 1: 1, 2: 1.5, 3: 2, 4: 3, 5: 6, 6: 30 };
/** And at least, so a rare sapling is an investment. */
const LEAST_TREES: Record<number, number> = { 5: 0.5, 6: 2 };

/** With a crook, which rolls every leaf twice. */
const perTree = (t: Tree) => 2 * LEAVES * t.chance;
const perHour = (t: Tree, soil = 1) => TICKS_PER_HOUR * potYields(t)[0][1] * soil;
const others = (t: Tree) => potYields(t).slice(1).map(([, count]) => Math.round(TICKS_PER_HOUR * count)).join(" / ");
const problems: string[] = [];
const rows = TREES.map((t) => {
  const [drop, count] = MADE_OF[t.ring] ?? [t.ring, 1];
  const source = TREES.find((other) => other.drop === drop && other !== t);
  const from = TREES.find((other) => t.from === `sky_trees:${other.id}_sapling`);
  const cost = source && (8 * count) / perTree(source);
  if (from && from.tier > t.tier + 1) problems.push(`${t.id}: its sapling comes from a much rarer tree (${from.id})`);
  if (cost && cost > MOST_TREES[t.tier]) problems.push(`${t.id}: the ring takes ${cost.toFixed(1)} ${source.name} Trees, more than ${MOST_TREES[t.tier]}`);
  if (cost && cost < (LEAST_TREES[t.tier] ?? 0)) problems.push(`${t.id}: the ring takes only ${cost.toFixed(1)} ${source.name} Trees`);
  return {
    tree: t.id,
    tier: TIERS[t.tier].name,
    "per tree": Number(perTree(t).toFixed(1)),
    "pot/h": Number(perHour(t).toFixed(1)),
    "pot/h best soil": Number(perHour(t, Math.max(...SOILS.map((s) => s.speed))).toFixed(1)),
    "full pot/h": Number((perHour(t, topSpeed(Math.max(...SOILS.map((s) => s.speed)))) * (POT_RANKS.length + 1)).toFixed(1)),
    "sapling / log / stick / leaves per h": others(t),
    "ring costs": cost ? `${cost.toFixed(1)} ${source.name} Trees` : "",
  };
});
if (!process.argv.includes("--check")) console.table(rows);
if (problems.length) {
  console.error(problems.join("\n"));
  process.exit(1);
}
