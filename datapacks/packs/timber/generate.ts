#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for the timber pack.
 *
 * Break a log with an axe and the rest of the tree falls with normal drops; sneak to break one log.
 * Each player picks the mode (timber.mode: always, while sneaking, or off). The axe stops one
 * point before it breaks, and the stump gets a sapling from the inventory or the sack.
 * Builds are safe: the pack only fells a trunk whose top touches leaves that grew there
 * (persistent=false); leaves a player placed are persistent. It follows only natural logs,
 * never below the broken one, and stops after `maxLogsPerChop`.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta, every } from "../../lib/datapack.ts";
import { NATURAL_LOGS, SCAN_TICKS, atBrokenLog, markItemsSeen, minedObjective, minedObjectiveSetup } from "../../lib/logs.ts";
import { AXES, MODES, REPLANT, TIMBER_CONFIG } from "./timber.manifest.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);
const NS = "timber";

const meta = createPackMeta(
  "Timber — break a log with an axe to fell the whole tree (sneak for one log); replants the stump",
);
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");
await clean();

await emit("minecraft/tags/function/load.json", { values: [`${NS}:load`] });
await emit(`${NS}/tags/block/natural_logs.json`, { values: NATURAL_LOGS.map((l) => `minecraft:${l}`) });
await emit(`${NS}/tags/block/canopy.json`, {
  values: ["minecraft:nether_wart_block", "minecraft:warped_wart_block", "minecraft:shroomlight"],
});

await emit(`${NS}/function/load.mcfunction`, [
  `scoreboard objectives add ${NS} dummy`,
  // Ticks spent sneaking. A predicate with is_sneaking would be simpler, but Horizon fails
  // predicates in tick functions (see atBrokenLog).
  `scoreboard objectives add ${NS}.sneak minecraft.custom:minecraft.sneak_time`,
  `scoreboard objectives add ${NS}.mode dummy`,
  // Trees felled per player. The Quest Book reads it.
  `scoreboard objectives add ${NS}.trees dummy`,
  ...minedObjectiveSetup(NS),
  every(`${NS}:scan`, SCAN_TICKS),
].join("\n"));

await emit(`${NS}/function/scan.mcfunction`, [
  every(`${NS}:scan`, SCAN_TICKS),
  "# A player who broke a natural log since the last scan gets a timber score of 1.",
  ...NATURAL_LOGS.map(
    (log) => `execute as @a[scores={${minedObjective(NS, log)}=1..}] run scoreboard players set @s ${NS} 1`,
  ),
  "# Mode always (unset or 0): fell unless sneaking. Mode sneaking (1): fell only while sneaking.",
  `execute as @a[scores={${NS}=1}] unless score @s ${NS}.mode matches 1.. unless score @s ${NS}.sneak matches 1.. if items entity @s weapon.mainhand #minecraft:axes at @s run function ${NS}:find`,
  `execute as @a[scores={${NS}=1,${NS}.mode=${MODES.sneaking},${NS}.sneak=1..}] if items entity @s weapon.mainhand #minecraft:axes at @s run function ${NS}:find`,
  `execute as @a[scores={${NS}=1}] run function ${NS}:clear`,
  `scoreboard players reset @a ${NS}.sneak`,
  markItemsSeen(NS),
].join("\n"));

await emit(`${NS}/function/clear.mcfunction`, [
  `scoreboard players reset @s ${NS}`,
  ...NATURAL_LOGS.map((log) => `scoreboard players reset @s ${minedObjective(NS, log)}`),
].join("\n"));

await emit(`${NS}/function/find.mcfunction`, [
  "# As the player: run the felling at the block the log dropped from.",
  `tag @s add ${NS}.actor`,
  atBrokenLog(NS, `function ${NS}:fell_from`),
  `tag @s remove ${NS}.actor`,
].join("\n"));

await emit(`${NS}/function/fell_from.mcfunction`, [
  "# At the broken log. Fell only a natural tree: climb the trunk and look for grown canopy at its top.",
  `scoreboard players set #tree ${NS} 0`,
  `execute if block ~ ~1 ~ #${NS}:natural_logs positioned ~ ~1 ~ run function ${NS}:climb`,
  `execute unless score #tree ${NS} matches 1 run return 0`,
  `scoreboard players set #budget ${NS} ${TIMBER_CONFIG.maxLogsPerChop}`,
  `execute as @a[tag=${NS}.actor,limit=1] run function ${NS}:axe_budget`,
  `execute if score #budget ${NS} matches ..0 as @a[tag=${NS}.actor,limit=1] run return run title @s actionbar {"text":"Your axe is nearly broken: repair it to fell trees.","color":"red"}`,
  `scoreboard players operation #allowed ${NS} = #budget ${NS}`,
  `scoreboard players set #kind ${NS} 0`,
  ...REPLANT.map((t, k) => `execute if block ~ ~1 ~ minecraft:${t.log} run scoreboard players set #kind ${NS} ${k + 1}`),
  `scoreboard players set #felled ${NS} 0`,
  `function ${NS}:spread`,
  `scoreboard players set #planted ${NS} 0`,
  `execute if block ~ ~ ~ minecraft:air as @a[tag=${NS}.actor,limit=1] run function ${NS}:replant`,
  `execute if score #felled ${NS} matches 1.. as @a[tag=${NS}.actor,limit=1] run function ${NS}:wear`,
].join("\n"));

const CANOPY_SIDES = ["~ ~1 ~", "~1 ~ ~", "~-1 ~ ~", "~ ~ ~1", "~ ~ ~-1"];
await emit(`${NS}/function/climb.mcfunction`, [
  `execute if block ~ ~1 ~ #${NS}:natural_logs positioned ~ ~1 ~ run return run function ${NS}:climb`,
  ...CANOPY_SIDES.flatMap((side) => [
    `execute if block ${side} #minecraft:leaves[persistent=false] run scoreboard players set #tree ${NS} 1`,
    `execute if block ${side} #${NS}:canopy run scoreboard players set #tree ${NS} 1`,
  ]),
].join("\n"));

// Neighbours on the same layer and the layer above, never below: trees grow up and out.
const NEIGHBOURS: string[] = [];
for (const dy of [0, 1]) {
  for (const dx of [-1, 0, 1]) {
    for (const dz of [-1, 0, 1]) {
      if (dx === 0 && dy === 0 && dz === 0) continue;
      NEIGHBOURS.push(`~${dx || ""} ~${dy || ""} ~${dz || ""}`);
    }
  }
}
await emit(`${NS}/function/spread.mcfunction`, [
  `execute if score #budget ${NS} matches ..0 run return 0`,
  ...NEIGHBOURS.map(
    (n) => `execute positioned ${n} if block ~ ~ ~ #${NS}:natural_logs run function ${NS}:fell`,
  ),
].join("\n"));

await emit(`${NS}/function/fell.mcfunction`, [
  `execute if score #budget ${NS} matches ..0 run return 0`,
  "setblock ~ ~ ~ minecraft:air destroy",
  `scoreboard players remove #budget ${NS} 1`,
  `scoreboard players add #felled ${NS} 1`,
  `function ${NS}:spread`,
].join("\n"));

// Each extra log costs one durability point. set_damage works in fractions of the item's
// maximum, so the felled count is scaled by -1/max for the axe in hand. Unbreaking is ignored.
await emit(`${NS}/function/wear.mcfunction`, [
  `scoreboard players add @s ${NS}.trees 1`,
  ...AXES.map(
    (axe) =>
      `execute if items entity @s weapon.mainhand ${axe.item} store result storage ${NS}:wear damage double ${(-1 / axe.maxDamage).toFixed(8)} run scoreboard players get #felled ${NS}`,
  ),
  `function ${NS}:apply_wear with storage ${NS}:wear`,
  // Keep the sacks pack's pickup line from replacing this message for two seconds.
  "scoreboard players set @s sack.ab_hold 40",
  `execute if score #planted ${NS} matches 0 run title @s actionbar ["",{"text":"Timber! ","color":"green"},{"score":{"name":"#felled","objective":"${NS}"},"color":"yellow"},{"text":" logs","color":"green"}]`,
  `execute if score #planted ${NS} matches 1 run title @s actionbar ["",{"text":"Timber! ","color":"green"},{"score":{"name":"#felled","objective":"${NS}"},"color":"yellow"},{"text":" logs, sapling planted","color":"green"}]`,
  `execute if score #felled ${NS} = #allowed ${NS} if score #allowed ${NS} matches ..${TIMBER_CONFIG.maxLogsPerChop - 1} run tellraw @s {"text":"Timber stopped one use before your axe breaks. Repair it to fell the rest.","color":"gold"}`,
  "playsound minecraft:block.wood.break block @s ~ ~ ~ 1 0.8",
].join("\n"));

// Logs the axe in hand can still fell, keeping its last durability point: max - damage - 1.
await emit(`${NS}/function/axe_budget.mcfunction`, [
  `scoreboard players set #max ${NS} 0`,
  ...AXES.map((axe) => `execute if items entity @s weapon.mainhand ${axe.item} run scoreboard players set #max ${NS} ${axe.maxDamage}`),
  `execute store result score #dmg ${NS} run data get entity @s SelectedItem.components."minecraft:damage"`,
  `scoreboard players operation #max ${NS} -= #dmg ${NS}`,
  `scoreboard players remove #max ${NS} 1`,
  `scoreboard players operation #budget ${NS} < #max ${NS}`,
].join("\n"));

// As the player, at the emptied stump: plant the felled kind's sapling on its soil, paid with one
// from the inventory, else one from the sack (sacks pack: score sack.<sapling>).
await emit(`${NS}/function/replant.mcfunction`, REPLANT.map(
  (t, k) => `execute if score #kind ${NS} matches ${k + 1} if block ~ ~-1 ~ ${t.soil} run function ${NS}:plant/${t.sapling}`,
).join("\n"));
for (const t of REPLANT) {
  await emit(`${NS}/function/plant/${t.sapling}.mcfunction`, [
    `execute store success score #planted ${NS} run clear @s minecraft:${t.sapling} 1`,
    `execute if score #planted ${NS} matches 0 if score @s sack.${t.sapling} matches 1.. store success score #planted ${NS} run scoreboard players remove @s sack.${t.sapling} 1`,
    `execute if score #planted ${NS} matches 1 run setblock ~ ~ ~ minecraft:${t.sapling}`,
  ].join("\n"));
}

await emit(
  `${NS}/function/apply_wear.mcfunction`,
  '$item modify entity @s weapon.mainhand {"type":"minecraft:set_damage","damage":$(damage),"add":true}',
);

console.log("Generated timber.");
