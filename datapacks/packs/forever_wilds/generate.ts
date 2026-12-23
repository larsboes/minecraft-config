#!/usr/bin/env bun
// Override decoration slots, not biomes, noise, structures or sapling growth.
import { writeFile } from "node:fs/promises";
import { join } from "node:path";
import { createEmitter, createPackMeta } from "../../lib/datapack.ts";

const root = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(root);
await clean();
await writeFile(join(root, "pack.mcmeta"), JSON.stringify(createPackMeta("Forever Wilds — woods and riverbanks"), null, 2) + "\n");

const mc = (name: string) => "minecraft:" + name;
const wild = (name: string) => "forever_wilds:" + name;
const kind = (type: string) => ({ type: mc(type) });
const feature = (id: string, value: object) => emit(`forever_wilds/worldgen/feature/${id}.json`, value);
const override = (id: string, value: object) => emit(`minecraft/worldgen/placed_feature/${id}.json`, value);
const filter = (predicate: object) => ({ ...kind("block_predicate_filter"), predicate });
const count = (count: number) => ({ ...kind("count"), count });
const height = (heightmap: string) => ({ ...kind("heightmap"), heightmap });
const matches = (blocks: string[], y = 0) => ({ ...kind("matching_blocks"), blocks: blocks.map(mc), offset: [0, y, 0] });
const uniform = (min_inclusive: number, max_inclusive: number) => ({ ...kind("uniform"), min_inclusive, max_inclusive });
const state = (id: string, properties: Record<string, string> = {}) => ({ id: mc(id), properties });
const weighted = (pairs: [string | object, number][]) => ({
  ...kind("weighted"), entries: pairs.map(([data, weight]) => ({ data: typeof data === "string" ? mc(data) : data, weight })),
});
const litter = ["north", "south", "east", "west"].flatMap(facing =>
  [1, 2, 3].map(n => state("leaf_litter", { facing, segment_amount: String(n) })));
const scatter = (radius: number, tries: number) => ({
  ...kind("place_on_ground"), radius, tries, height: 2,
  block_state_provider: weighted(litter.map(data => [data, 1])),
});

async function tree(name: string, wood: string, base: number, spread: number, crown: object, branching = false) {
  await feature(name, {
    ...kind("tree"), below_trunk_provider: mc("soil_beneath_tree"), ignore_vines: true,
    trunk_provider: state(wood + "_log", { axis: "y" }),
    foliage_provider: state(wood + "_leaves", { distance: "7", persistent: "false", waterlogged: "false" }),
    trunk_placer: { ...kind(branching ? "fancy_trunk_placer" : "straight_trunk_placer"),
      base_height: base, height_rand_a: spread, height_rand_b: 1 },
    foliage_placer: crown,
    minimum_size: { ...kind("two_layers_feature_size"), limit: 2, upper_size: branching ? 1 : 2 },
    decorators: wood === "spruce" ? [] : [scatter(4, 38)],
  });
  await emit(`forever_wilds/worldgen/placed_feature/${name}.json`, {
    feature: wild(name), placement: [filter({ ...kind("would_survive"), state: mc(wood + "_sapling") })],
  });
}

await tree("bough_oak", "oak", 8, 6, { ...kind("fancy_foliage_placer"), height: 4, offset: 4, radius: 2 }, true);
await tree("silver_birch", "birch", 7, 5, { ...kind("blob_foliage_placer"), height: 4, offset: 0, radius: 2 });
await tree("spire", "spruce", 9, 6, { ...kind("spruce_foliage_placer"), offset: 1, radius: uniform(2, 3), trunk_height: uniform(2, 4) });
await tree("high_pine", "spruce", 10, 5, { ...kind("pine_foliage_placer"), height: uniform(4, 6), offset: 1, radius: 2 });

// Ground detail after Geophilic, whose 3.7 datapack ships pre-26.3 feature files that 26.3 does not load.
// Only dense forest slots carry it. Sparse meadow and windswept slots would place a rock every 60+ chunks.
const placed = (name: string, value: object) => emit(`forever_wilds/worldgen/placed_feature/${name}.json`, value);
await placed("mossy_boulder", { feature: mc("forest_rock"), placement: [] });
await feature("stump", {
  ...kind("tree"), below_trunk_provider: mc("soil_beneath_tree"), ignore_vines: true,
  trunk_provider: state("oak_log", { axis: "y" }),
  foliage_provider: state("oak_leaves", { distance: "7", persistent: "false", waterlogged: "false" }),
  trunk_placer: { ...kind("straight_trunk_placer"), base_height: 1, height_rand_a: 1, height_rand_b: 0 },
  foliage_placer: { ...kind("blob_foliage_placer"), height: 0, offset: 0, radius: 0 },
  minimum_size: { ...kind("two_layers_feature_size"), limit: 1, lower_size: 0, upper_size: 1 },
  decorators: [kind("trunk_vine")],
});
await placed("stump", { feature: wild("stump"), placement: [filter({ ...kind("would_survive"), state: mc("oak_sapling") })] });

// Chances are conditional on earlier choices failing. Keep vanilla trees, bees and windfall.
const selector = (fallback: string | object, choices: [number, string | object][]) => ({
  ...kind("random_selector"), default: fallback, features: choices.map(([chance, feature]) => ({ chance, feature })),
});
const deciduous: [number, string][] = [
  [0.012, wild("mossy_boulder")], [0.015, wild("stump")],
  [0.035, mc("fallen_oak_tree")], [0.022, mc("fallen_birch_tree")],
  [0.36, wild("bough_oak")], [0.28, wild("silver_birch")],
];
const stands: [string, number, string, [number, string][]][] = [
  ["trees_birch_and_oak_leaf_litter", 10, "oak_bees_0002_leaf_litter",
    [...deciduous, [0.30, mc("birch_bees_0002_leaf_litter")], [0.24, mc("fancy_oak_bees_0002_leaf_litter")]]],
  ["trees_flower_forest", 7, "oak_bees_002", [...deciduous, [0.35, mc("birch_bees_002")]]],
  ["trees_birch", 10, "birch_bees_0002", [[0.01, wild("mossy_boulder")], [0.055, mc("fallen_birch_tree")], [0.48, wild("silver_birch")]]],
  ["trees_taiga", 10, "spruce_checked", [[0.025, wild("mossy_boulder")], [0.05, mc("fallen_spruce_tree")], [0.32, wild("spire")],
    [0.27, wild("high_pine")], [0.36, mc("pine_checked")]]],
  ["trees_windswept_hills", -5, "spruce_checked", [[0.35, wild("high_pine")], [0.2, wild("bough_oak")]]],
  ["trees_meadow", -32, "fancy_oak_bees", [[0.45, wild("bough_oak")], [0.35, wild("silver_birch")]]],
  ["trees_water", -6, "oak_checked", [[0.22, mc("fallen_oak_tree")], [0.35, wild("bough_oak")]]],
];
for (const [slot, density, fallback, choices] of stands) {
  await feature(slot, selector(mc(fallback), choices));
  await override(slot, { feature: wild(slot), placement: [
    density > 0 ? count(density) : { ...kind("rarity_filter"), chance: -density },
    kind("in_square"), { ...kind("surface_water_depth_filter"), max_water_depth: 0 },
    height("OCEAN_FLOOR"), kind("biome"),
  ] });
}

const plant = (pairs: [string | object, number][]) => ({ ...kind("simple_block"), to_place: weighted(pairs) });
await feature("understory", plant([
  ["short_grass", 45], ["fern", 19], ["moss_carpet", 11], ["bush", 2], ["brown_mushroom", 1],
  ...litter.map(data => [data, 1] as [object, number]),
]));
await feature("heath", plant([["fern", 28], ["short_grass", 14], ["moss_carpet", 9], ["sweet_berry_bush", 1]]));
await feature("pasture", plant([
  ["short_grass", 62], ["tall_grass", 6], ["oxeye_daisy", 2], ["cornflower", 1], ["wildflowers", 4],
]));
await feature("wetland", plant([["short_grass", 9], ["fern", 5], ["moss_carpet", 5], ["firefly_bush", 1]]));
const offset = (range: number) => ({ ...kind("trapezoid"), min: -range, max: range, plateau: 0 });
const soil = matches(["grass_block", "podzol", "dirt", "coarse_dirt", "moss_block", "mud"], -1);
const patch = (clusters: number, tries: number) => [
  count(clusters), kind("in_square"), count(tries),
  { ...kind("offset"), x: offset(5), y: offset(0), z: offset(5) },
  height("MOTION_BLOCKING_NO_LEAVES"), kind("biome"), filter(matches(["air"])), filter(soil),
];
for (const [slot, mix, clusters, tries] of [
  ["forest", "understory", 4, 12], ["taiga", "heath", 4, 12], ["taiga_2", "heath", 3, 10],
  ["meadow", "pasture", 6, 14], ["plain", "pasture", 5, 14], ["normal", "wetland", 3, 10],
] as const) {
  await override("patch_grass_" + slot, { feature: wild(mix), placement: patch(clusters, tries) });
}

// Keep underwater disks. Allow smaller shelves at the waterline, never on a dry inland slope.
const water = (x: number, y: number, z: number) => ({
  ...kind("matching_fluids"), fluids: [mc("water")], offset: [x, y, z],
});
const bank = { ...kind("any_of"), predicates: [
  water(1, -1, 0), water(-1, -1, 0), water(0, -1, 1), water(0, -1, -1),
] };
await feature("shingle", {
  ...kind("disk"), radius: uniform(1, 3), half_height: 1,
  state_provider: { id: mc("gravel") }, target: matches(["grass_block", "dirt", "sand"]),
});
await override("disk_gravel", { feature: wild("shingle"), placement: [
  count(3), kind("in_square"), height("OCEAN_FLOOR_WG"), kind("biome"),
  filter({ ...kind("any_of"), predicates: [water(0, 0, 0), bank] }),
] });

// The same grass slot serves several coasts and windy hills. Test the substrate before decorating.
await feature("edge", selector({ feature: mc("grass"), placement: [filter(soil)] }, [
  [0.025, { feature: mc("forest_rock"), placement: [filter(matches(["stone", "gravel"], -1))] }],
  [0.02, { feature: { ...kind("simple_block"), to_place: state("oak_log", { axis: "x" }) },
    placement: [filter(matches(["sand"], -1)), filter(bank)] }],
  [0.18, { feature: mc("sugar_cane"), placement: [filter(bank), filter({ ...kind("would_survive"), state: mc("sugar_cane") })] }],
]));
await override("patch_grass_badlands", { feature: wild("edge"), placement: [
  count(2), kind("in_square"), count(9), { ...kind("offset"), x: offset(4), y: offset(0), z: offset(4) },
  height("MOTION_BLOCKING_NO_LEAVES"), kind("biome"), filter(matches(["air"])),
] });
await feature("marsh_oak", {
  ...kind("tree"), below_trunk_provider: mc("soil_beneath_tree"), ignore_vines: false,
  trunk_provider: state("oak_log", { axis: "y" }),
  foliage_provider: state("oak_leaves", { distance: "7", persistent: "false", waterlogged: "false" }),
  trunk_placer: { ...kind("straight_trunk_placer"), base_height: 6, height_rand_a: 3, height_rand_b: 1 },
  foliage_placer: { ...kind("blob_foliage_placer"), height: 3, offset: 0, radius: 3 },
  minimum_size: kind("two_layers_feature_size"),
  decorators: [{ ...kind("leave_vine"), probability: 0.39 }],
});
await override("trees_swamp", { feature: wild("marsh_oak"), placement: [
  count(3), kind("in_square"), { ...kind("surface_water_depth_filter"), max_water_depth: 2 },
  height("OCEAN_FLOOR"), kind("biome"), filter({ ...kind("would_survive"), state: mc("oak_sapling") }),
] });
