#!/usr/bin/env bun
/**
 * Minecart stations: a hopper with a name is a station, a paper with the same name is its ticket.
 * The ticket jumps from the rider's inventory into the hopper before the cart arrives. A comparator
 * on the hopper can then set a junction. Afterwards the ticket returns to the rider.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta, every } from "../../lib/datapack.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

const EVERY = 4; // ticks between checks: a cart at full speed moves 1.6 blocks
const TAKE = 8; // blocks from the hopper at which the ticket is taken
const ARM = 16; // a rider must come from farther away, so a departure takes no ticket
const HOLD = 120; // ticks that the ticket stays in the hopper
const REACH = 60; // ray steps of 0.1 blocks when a player places a hopper
const STATION = "@e[type=minecraft:marker,tag=stations.station";

await writeFile(
  join(ROOT, "pack.mcmeta"),
  JSON.stringify(createPackMeta("Stations: a paper named like a hopper is a minecart ticket"), null, 2) + "\n"
);
await clean();

const fn = (name: string, lines: string[]) => emit(`stations/function/${name}.mcfunction`, lines.join("\n"));

await emit("minecraft/tags/function/load.json", { values: ["stations:load"] });
await fn("load", [
  "scoreboard objectives add stations.placed minecraft.used:minecraft.hopper",
  "scoreboard objectives add stations.time dummy",
  every("stations:pass", EVERY)
]);

await fn("pass", [
  every("stations:pass", EVERY),
  "execute as @a[scores={stations.placed=1..}] at @s run function stations:placed",
  `execute as ${STATION},scores={stations.time=1..}] at @s run function stations:hold`,
  "execute as @a at @s run function stations:rider"
]);

// ---- A name tag renames a hopper, as it does a mob ----
await emit("stations/advancement/tagged.json", {
  criteria: {
    tagged: {
      trigger: "minecraft:default_block_use",
      conditions: {
        // The trigger carries no tool, so the function looks for the name tag.
        location: { type: "minecraft:location_check", predicate: { block: { blocks: "minecraft:hopper" } } }
      }
    }
  },
  rewards: { function: "stations:tagged" }
});
await fn("tagged", [
  "advancement revoke @s only stations:tagged",
  "execute unless items entity @s weapon.mainhand minecraft:name_tag[minecraft:custom_name] run return 0",
  "scoreboard players set #steps stations.time 0",
  "execute at @s anchored eyes positioned ^ ^ ^ run function stations:tag_ray"
]);
await fn("tag_ray", [
  "execute if block ~ ~ ~ minecraft:hopper align xyz positioned ~0.5 ~0.5 ~0.5 run return run function stations:rename",
  "scoreboard players add #steps stations.time 1",
  `execute if score #steps stations.time matches ..${REACH} positioned ^ ^ ^0.1 run function stations:tag_ray`
]);
// The marker holds a copy of the name, so it is made anew.
await fn("rename", [
  "# A ticket in the hopper belongs to a rider: wait until it is back.",
  `execute if entity ${STATION},scores={stations.time=1..},distance=..0.4] run return 0`,
  'data modify block ~ ~ ~ CustomName set from entity @s SelectedItem.components."minecraft:custom_name"',
  "execute if entity @s[gamemode=!creative] run item modify entity @s weapon.mainhand stations:minus_one",
  `kill ${STATION},distance=..0.4]`,
  "function stations:found"
]);

// ---- A station is a marker inside a named hopper ----
await fn("placed", [
  "scoreboard players reset @s stations.placed",
  "function stations:register"
]);
// Also for operators: look at a named hopper and run /function stations:register.
await fn("register", [
  "scoreboard players set #steps stations.time 0",
  "execute at @s anchored eyes positioned ^ ^ ^ run function stations:ray"
]);
await fn("ray", [
  "execute if block ~ ~ ~ minecraft:hopper align xyz positioned ~0.5 ~0.5 ~0.5 run return run function stations:found",
  "scoreboard players add #steps stations.time 1",
  `execute if score #steps stations.time matches ..${REACH} positioned ^ ^ ^0.1 run function stations:ray`
]);
await fn("found", [
  "execute unless data block ~ ~ ~ CustomName run return 0",
  `execute if entity ${STATION},distance=..0.4] run return 0`,
  'summon minecraft:marker ~ ~ ~ {Tags:["stations.station","stations.new"]}',
  "data modify entity @e[type=minecraft:marker,tag=stations.new,distance=..0.4,limit=1] data.name set from block ~ ~ ~ CustomName",
  "tag @e[type=minecraft:marker,tag=stations.new] remove stations.new",
  'tellraw @s {"text":"Station ready. A paper with the same name is its ticket.","color":"green"}',
  "playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.7 1.2"
]);

// ---- A rider who comes from outside gives the ticket at the nearest station ----
await fn("rider", [
  "tag @s remove stations.riding",
  "execute on vehicle if entity @s[type=minecraft:minecart] on passengers run tag @s add stations.riding",
  "execute unless entity @s[tag=stations.riding] run return run tag @s remove stations.armed",
  `execute unless entity ${STATION},distance=..${ARM}] run return run tag @s add stations.armed`,
  "execute unless entity @s[tag=stations.armed] run return 0",
  `execute at ${STATION},distance=..${TAKE},sort=nearest,limit=1] run function stations:arrive`
]);
await fn("arrive", [
  "tag @s remove stations.armed",
  `execute unless block ~ ~ ~ minecraft:hopper run return run kill ${STATION},distance=..0.4]`,
  "execute if data block ~ ~ ~ Items[0] run return 0",
  "data modify storage stations:io papers set value []",
  'data modify storage stations:io papers append from entity @s Inventory[{id:"minecraft:paper"}]',
  "function stations:next"
]);
// Names are compared as data and never put into a command, so a name cannot run one.
await fn("next", [
  "execute unless data storage stations:io papers[0] run return 0",
  `data modify storage stations:io name set from entity ${STATION},distance=..0.4,limit=1] data.name`,
  "scoreboard players set #other stations.time 1",
  'execute if data storage stations:io papers[0].components."minecraft:custom_name" store success score #other stations.time run data modify storage stations:io name set from storage stations:io papers[0].components."minecraft:custom_name"',
  "data modify storage stations:io slot set from storage stations:io papers[0].Slot",
  "data remove storage stations:io papers[0]",
  "execute if score #other stations.time matches 1.. run return run function stations:next",
  "execute store result storage stations:take slot int 1 run data get storage stations:io slot",
  "function stations:take with storage stations:take"
]);
await emit("stations/item_modifier/one.json", { type: "minecraft:set_count", count: 1 });
await emit("stations/item_modifier/minus_one.json", { type: "minecraft:set_count", count: -1, add: true });
await fn("take", [
  "$item replace block ~ ~ ~ container.0 from entity @s container.$(slot) stations:one",
  "execute unless data block ~ ~ ~ Items[0] run return 0",
  "$item modify entity @s container.$(slot) stations:minus_one",
  `scoreboard players set ${STATION},distance=..0.4] stations.time ${HOLD}`,
  "tag @a remove stations.guest",
  "tag @s add stations.guest",
  'title @s actionbar {"text":"Ticket taken. Next stop: your station","color":"gold"}',
  "playsound minecraft:block.note_block.chime master @s ~ ~ ~ 1 1.2"
]);

// ---- Give the ticket back ----
await fn("hold", [
  `scoreboard players remove @s stations.time ${EVERY}`,
  "execute if score @s stations.time matches 1.. run return 0",
  "execute unless data block ~ ~ ~ Items[0] run return 0",
  "execute positioned ~ ~1 ~ if entity @a[tag=stations.guest,distance=..24] at @a[tag=stations.guest,distance=..24,limit=1] run return run function stations:return",
  "function stations:return"
]);
await fn("return", [
  'summon minecraft:item ~ ~ ~ {Tags:["stations.ticket"],PickupDelay:0s,Item:{id:"minecraft:paper",count:1}}',
  "execute at @s run data modify entity @e[type=minecraft:item,tag=stations.ticket,limit=1] Item set from block ~ ~ ~ Items[0]",
  "tag @e[type=minecraft:item,tag=stations.ticket] remove stations.ticket",
  "execute at @s run item replace block ~ ~ ~ container.0 with minecraft:air",
  "tag @a remove stations.guest"
]);
