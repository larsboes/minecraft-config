// Compare each playable loot table and purchase path to the companions' preview data.
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { benefits, MAX_BATCH, OFFERS, rotations, specs, yields } from "./packs/village_life/economy.ts";
import { BUILDINGS } from "./packs/village_life/buildings.manifest.ts";
import { LEVELS, PROFESSIONS } from "./packs/village_life/village_life.manifest.ts";

const pack = `${import.meta.dir}/packs/village_life`;
const read = (file: string) => readFileSync(`${pack}/${file}`, "utf8");
const commands = (file: string) => read(`data/village_life/function/${file}.mcfunction`);
const catalog = JSON.parse(read("atlas.generated.json"));
assert.equal(JSON.stringify(catalog.yields), JSON.stringify(yields), "Atlas goods differ from the pack");
assert.deepEqual(catalog.trades, OFFERS);
assert.ok(read("mod-table.generated.rs").includes(`TABLE: i32 = ${catalog.table};`));
assert.equal(benefits.length, BUILDINGS.length);
for (const b of [...benefits, ...specs]) {
  for (const id of b.jobs) assert.ok(PROFESSIONS.some(p => p.id === id));
}

let tables = 0;
for (const [level, jobs] of yields.entries()) {
  for (const [job, tier] of jobs.entries()) {
    const { id, goods } = PROFESSIONS[job];
    const available = tier.filter(g => g.weight > 0);
    if (!level) assert.equal(available.length, goods.length);
    if (level === LEVELS.length - 1) assert.ok(available.length > goods.length);
    for (let f = 0; f <= available.length; f++) {
      const path = `data/village_life/loot_table/work/${id}/${level + 1}_${f}.json`;
      const [pool] = JSON.parse(read(path)).pools;
      assert.equal(pool.rolls, 1);
      assert.equal(pool.entries.length, available.length);
      for (const [i, g] of available.entries()) {
        const entry = pool.entries[i];
        assert.equal(entry.name, `minecraft:${g.item}`);
        assert.equal(entry.weight, g.weight * (i + 1 === f ? 2 : 1));
        const count = entry.modifier?.find((m: {type: string}) => m.type === "minecraft:set_count")?.count ?? 1;
        assert.equal(count.min ?? count, g.min);
        assert.equal(count.max ?? count, g.max);
        if (g.modifier) assert.deepEqual(entry.modifier.at(-1), g.modifier);
      }
      tables++;
    }
  }
  const specials = OFFERS.flatMap((t, i) => !t.permanent && t.minLevel <= level + 1 ? [i] : []);
  assert.deepEqual(new Set(rotations[level].flat()), new Set(specials));
  for (const [k, ids] of rotations[level].entries()) {
    assert.equal(new Set(ids).size, Math.min(2, specials.length));
    for (const i of ids) assert.ok(commands("trades/stock").includes(`matches ${level + 1} if score #period_n vl matches ${k} run function village_life:trades/count_${i}`));
  }
}

function ordered(path: string, ...fragments: string[]) {
  const lines = commands(path).split("\n");
  let last = -1;
  for (const part of fragments) {
    last = lines.findIndex((line, i) => i > last && line.includes(part));
    assert.notEqual(last, -1, `${path}: missing or out of order: ${part}`);
  }
}
for (const [i, t] of OFFERS.entries()) {
  ordered(`trades/buy_${i}`, "village/refresh", "trades/stock", `#t${i} vl matches 0.. run function village_life:trades/pay_${i}`);
  ordered(`trades/pay_${i}`, `#cost vl ${t.giveCount}`, `#qty vl ${MAX_BATCH}`, `vl.q${i} = #t${i}`, "#cost vl *= #qty", `#cost vl > #t${i}`, `sack.${t.giveItem}`, "#need vl -= #left", "request/clear", "#paid vl = #need", "request/take", "#left vl matches 0", `#out vl ${t.getCount}`, "#out vl *= #qty", `minecraft:${t.getItem}`, "trades/give");
}
ordered("village/collect", "#n vl < #l0", "#rate vl += #b0", "#n vl *= #rate", "work/farmer", "#working vl matches 0 run return", "#day vl = #today");
ordered("store/route_check", "tag=vl.private", "vl.route");
ordered("store/room", "tag=vl.route", "#tosack", "tag=vl.store]");
ordered("build/supply", "build/validate", "#ok", "run clear");
console.log(`Checked ${tables} weighted loot tables and ${OFFERS.length} trade paths.`);
