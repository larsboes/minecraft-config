// Check cross-pack contracts on generated commands, without spending a player's stock.
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { ITEM_TABLE } from "./lib/items.generated.ts";
import { REQUESTS } from "./packs/village_life/village_life.manifest.ts";

function lines(pack: string, fn: string) {
  const path = `${import.meta.dir}/packs/${pack}/data/${pack}/function/${fn}.mcfunction`;
  return readFileSync(path, "utf8").trim().split("\n");
}
const objectives = new Set(lines("sacks", "init").filter(l => l.startsWith("scoreboard objectives add ")).map(l => l.split(" ")[3]));
function ordered(commands: string[], ...parts: string[]) {
  let at = -1;
  for (const part of parts) {
    at = commands.findIndex((line, i) => i > at && line.includes(part));
    assert.notEqual(at, -1, `Missing or out of order: ${part}`);
  }
}

const slots = lines("stations", "issue/slot");
assert.equal(slots.length, 36);
slots.forEach((line, i) => ordered([line], `unless items entity @s container.${i} * run return run execute store success score #given stations.time run item replace entity @s container.${i} from entity`));
for (const item of ["paper", "hopper"]) {
  assert(objectives.has(`sack.${item}`));
  const issue = lines("stations", `issue/${item}`);
  ordered(issue, `unless score @s sack.${item} matches 1.. run return`, "minecraft:custom_name", "function stations:issue/slot",
    "unless score #given stations.time matches 1 run return", `scoreboard players remove @s sack.${item} 1`);
  assert(!issue.some(l => l.includes("xp ") || l.includes("experience ")));
}

const village = (fn: string) => lines("village_life", fn);
const deliver = village("village/deliver");
for (const [index, { item, count }] of REQUESTS.entries()) {
  const id = index + 1;
  const countLines = village(`request/count/${id}`);
  const pay = village(`request/deliver/${id}`);
  const tag = item.startsWith("#minecraft:") ? item.slice(11) : null;
  const expected = ITEM_TABLE.filter(([key, , , tags]) => tag ? tags.includes(tag) : key === item).map(([key]) => key);
  assert(expected.length > 0);
  for (const key of expected) assert(objectives.has(`sack.${key}`), key);
  assert.deepEqual(countLines.slice(1).map(l => l.split("+= @s sack.")[1]), expected);
  assert.deepEqual(pay.filter(l => l.includes(":request/take ")).map(l => l.split('id:"')[1].split('"')[0]), expected);
  ordered(deliver, "function village_life:request/have", `if score #have vl matches ${count}.. run function village_life:request/deliver/${id}`);
  ordered(pay, `set #left vl ${count}`, "#left vl < #stock vl", `set #need vl ${count}`, "#need vl -= #left vl",
    "if score #need vl matches 1.. run function village_life:request/clear", "unless score #paid vl = #need vl run return",
    ":request/take ", "unless score #left vl matches 0 run return", "give @s minecraft:emerald");
}
console.log(`Checked ticket and hopper transfers and ${REQUESTS.length} village request costs.`);
