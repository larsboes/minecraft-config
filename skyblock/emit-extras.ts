/** Emits what extras.ts lists: the mod's blocks and items, then the pack's recipes, loot and functions. */
import { CORES, CROWN, FRAMEWORK, HEART, ISLANDS, MACHINES, MEGA_TORCH, MODELS, MODEL_DATA, SEALS, SOILS } from "./extras.ts";
import { CRUSH } from "./gear.ts";
import { COMPOST } from "./gear.ts";
import { crownTexture, heapTexture, orbTexture, sealTexture } from "./textures.ts";

type Put = (path: string, content: Uint8Array | string | object) => Promise<unknown>;

export async function modExtras(ns: string, lang: Record<string, string>, put: Put) {
  const model = (path: string) => ({ model: { type: "minecraft:model", model: `${ns}:${path}` } });
  /** A full block with its own top. */
  const pillar = async (id: string, name: string, side: string, top: string, properties: object) => {
    lang[`block.${ns}.${id}`] = name;
    await put(`data/${ns}/horizon/block/${id}.json`, { template: "minecraft:stone", item: true, properties });
    await put(`assets/${ns}/blockstates/${id}.json`, { variants: { "": { model: `${ns}:block/${id}` } } });
    await put(`assets/${ns}/models/block/${id}.json`, { parent: "minecraft:block/cube_bottom_top", textures: { side, top, bottom: side } });
    await put(`assets/${ns}/items/${id}.json`, model(`block/${id}`));
  };
  const flatItem = async (id: string, name: string, texture: Uint8Array) => {
    lang[`item.${ns}.${id}`] = name;
    await put(`data/${ns}/horizon/item/${id}.json`, { template: "minecraft:stick" });
    await put(`assets/${ns}/models/item/${id}.json`, { parent: "minecraft:item/generated", textures: { layer0: `${ns}:item/${id}` } });
    await put(`assets/${ns}/items/${id}.json`, model(`item/${id}`));
    await put(`assets/${ns}/textures/item/${id}.png`, texture);
  };
  for (const m of MACHINES) await pillar(m.id, m.name, m.side, m.top, { hardness: 2 });
  for (const i of ISLANDS) await pillar(`${i.id}_island`, `${i.name} Island`, i.side, i.top, { hardness: 0.5 });
  const heart = `${ns}:block/${HEART.id}`;
  await pillar(HEART.id, HEART.name, heart, heart, { hardness: 2, light: 15, sounds: "minecraft:amethyst_block" });
  await put(`assets/${ns}/textures/block/${HEART.id}.png`, orbTexture("9fe8ff", true));
  for (const soil of SOILS) await flatItem(soil.id, soil.name, heapTexture(soil.color));
  await flatItem(COMPOST.id, COMPOST.name, heapTexture(COMPOST.color));
  for (const core of CORES) await flatItem(core.id, core.name, orbTexture(core.color));
  for (const seal of SEALS) await flatItem(seal.id, seal.name, sealTexture(seal.color));
  await flatItem(CROWN.id, CROWN.name, crownTexture(SEALS.map((s) => s.color)));
  // A thick post with a glowing head, from vanilla's own pictures.
  lang[`block.${ns}.${MEGA_TORCH.id}`] = MEGA_TORCH.name;
  await put(`data/${ns}/horizon/block/${MEGA_TORCH.id}.json`, {
    template: "minecraft:glass",
    item: true,
    properties: { hardness: 1, light: 15, sounds: "minecraft:oak_planks" },
    shapes: { default: [[0.3125, 0, 0.3125, 0.6875, 1, 0.6875]] },
  });
  const cuboid = (from: number[], to: number[], texture: string) => ({
    from, to, faces: Object.fromEntries(["up", "down", "north", "south", "east", "west"].map((f) => [f, { texture }])),
  });
  await put(`assets/${ns}/blockstates/${MEGA_TORCH.id}.json`, { variants: { "": { model: `${ns}:block/${MEGA_TORCH.id}` } } });
  await put(`assets/${ns}/models/block/${MEGA_TORCH.id}.json`, {
    parent: "minecraft:block/block",
    textures: { post: "minecraft:block/oak_log", head: "minecraft:block/glowstone", particle: "minecraft:block/oak_log" },
    elements: [cuboid([6, 0, 6], [10, 11, 10], "#post"), cuboid([5, 11, 5], [11, 16, 11], "#head")],
  });
  await put(`assets/${ns}/items/${MEGA_TORCH.id}.json`, model(`block/${MEGA_TORCH.id}`));
  // Vanilla's own book picture.
  lang[`item.${ns}.quest_book`] = "Quest Book";
  await put(`data/${ns}/horizon/item/quest_book.json`, { template: "minecraft:stick" });
  await put(`assets/${ns}/models/item/quest_book.json`, { parent: "minecraft:item/generated", textures: { layer0: "minecraft:item/knowledge_book" } });
  await put(`assets/${ns}/items/quest_book.json`, model("item/quest_book"));
}

export async function packExtras(
  ns: string,
  sky: string,
  emit: (path: string, content: string | object) => Promise<unknown>,
  hammerTable: (item: string) => string,
) {
  for (const [item, result] of CRUSH) {
    await emit(`${sky}/loot_table/${hammerTable(item).split(":")[1]}.json`, {
      type: "minecraft:chest",
      pools: [{ rolls: 1, entries: [{ type: "minecraft:item", name: result }] }],
    });
  }
  // Mekanism's crusher already does the two steps before this one.
  await emit(`${sky}/recipe/crushing/dust.json`, {
    type: "mekanism:crushing",
    input: { count: 1, ingredient: "minecraft:sand" },
    output: { count: 1, id: `${ns}:dust` },
  });
  const shaped = (id: string, pattern: string[], key: Record<string, string>, count = 1) =>
    emit(`${ns}/recipe/${id}.json`, {
      type: "minecraft:crafting_shaped",
      category: "misc",
      pattern,
      key,
      result: { id: `${ns}:${id}`, ...(count > 1 ? { count } : {}) },
    });
  await emit(`${ns}/recipe/quest_book.json`, {
    type: "minecraft:crafting_shapeless",
    category: "misc",
    ingredients: ["#minecraft:planks", "#minecraft:saplings"],
    result: { id: `${ns}:quest_book` },
  });
  // The Overworld here has no bedrock to press flux dust on, and no spawner to take home.
  const other = (id: string, result: object, pattern: string[], key: Record<string, string>) =>
    emit(`${sky}/recipe/${id}.json`, { type: "minecraft:crafting_shaped", category: "misc", pattern, key, result });
  await other("flux_dust", { id: "fluxnetworks:flux_dust", count: 8 }, ["RRR", "ROR", "RRR"], { R: "minecraft:redstone", O: "minecraft:obsidian" });
  await other("spawner", { id: "apothic_spawners:spawner" }, ["OBO", "BEB", "OBO"], { O: "minecraft:obsidian", B: "minecraft:iron_bars", E: "minecraft:ender_eye" });
  await other("model_framework", { id: "hostilenetworks:blank_data_model" }, FRAMEWORK.pattern, FRAMEWORK.key);
  for (const m of MODELS) {
    const components = { "hostilenetworks:data_model": `hostilenetworks:${m.id}`, "hostilenetworks:data": MODEL_DATA, "minecraft:item_name": `${m.name} Model` };
    await other(`models/${m.id}`, { id: "hostilenetworks:data_model", components }, ["RRR", "RFR", "RRR"], { R: m.ring, F: "hostilenetworks:blank_data_model" });
  }
  for (const m of MACHINES) await shaped(m.id, m.pattern, m.key);
  for (const soil of SOILS) await shaped(soil.id, soil.pattern, soil.key, soil.count);
  for (const i of ISLANDS) {
    await shaped(`${i.id}_island`, ["DBD", "BCB", "DBD"], { D: "minecraft:dirt", B: "minecraft:bone_block", C: i.center });
  }
  for (const core of [...CORES, ...SEALS]) {
    await shaped(core.id, ["ABC", "DEF", "GHI"], Object.fromEntries(core.parts.map((part, n) => ["ABCDEFGHI"[n], part])));
  }
  await shaped(HEART.id, HEART.pattern, HEART.key);
  await shaped(CROWN.id, CROWN.pattern, CROWN.key);
  await shaped(MEGA_TORCH.id, MEGA_TORCH.pattern, MEGA_TORCH.key);

  // Run at the island block, which becomes ground. `keep` fills only air, so nothing built is lost.
  for (const i of ISLANDS) {
    const lines = [
      `setblock ~ ~ ~ ${i.ground}`,
      `fill ~-4 ~-2 ~-4 ~4 ~-1 ~4 ${i.base} keep`,
      `fill ~-4 ~ ~-4 ~4 ~ ~4 ${i.ground} keep`,
      `fillbiome ~-4 ~-8 ~-4 ~4 ~16 ~4 ${i.biome}`,
      `place feature ${i.feature} ~2 ~1 ~2`,
      ...i.plants.map((plant, n) => `setblock ~${n - 3} ~1 ~3 ${plant} keep`),
      ...i.animals.map((animal, n) => `summon ${animal} ~${(n % 3) - 3} ~1 ~${n > 2 ? -2 : -3}`),
      "playsound minecraft:block.beacon.activate block @a ~ ~ ~ 1 1.2",
    ];
    await emit(`${sky}/function/islands/${i.id}.mcfunction`, lines.join("\n"));
  }
}
