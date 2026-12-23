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
  "scoreboard objectives add tickets trigger",
  "execute unless data storage stations:book stops run data modify storage stations:book stops set value []",
  "execute unless score #next stations.time matches 2.. run scoreboard players set #next stations.time 2",
  "function stations:directory",
  every("stations:pass", EVERY)
]);

await fn("pass", [
  every("stations:pass", EVERY),
  "execute as @a[scores={stations.placed=1..}] at @s run function stations:placed",
  `execute as ${STATION},scores={stations.time=1..}] at @s run function stations:hold`,
  "execute as @a[scores={tickets=1..}] at @s run function stations:trigger",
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
  `execute as ${STATION},distance=..0.4] run function stations:forget`,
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
  "execute as @e[type=minecraft:marker,tag=stations.new,distance=..0.4] run function stations:index",
  "tag @e[type=minecraft:marker,tag=stations.new] remove stations.new",
  'tellraw @s {"text":"Station ready. Open Tickets or use /trigger tickets.","color":"green"}',
  "playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.7 1.2"
]);

// ---- Ticket office ----
// Keep buttons in world storage, not just on loaded markers. A fresh id on rename
// prevents an old dialog from spending paper on a different destination.
const scan = `execute as ${STATION}] at @s run function stations:check`;
await fn("directory", [
  every("stations:directory", 100),
  "scoreboard players enable @a tickets",
  scan,
]);
await fn("check", [
  "execute unless block ~ ~ ~ minecraft:hopper run return run function stations:forget",
  "execute unless data block ~ ~ ~ CustomName run return run function stations:forget",
  "execute if score @s stations.time matches 1.. run return 0",
  "execute store success score #changed stations.time run data modify entity @s data.name set from block ~ ~ ~ CustomName",
  "execute if score #changed stations.time matches 1 if data entity @s data.id run function stations:remove with entity @s data",
  "execute if score #changed stations.time matches 1 run data remove entity @s data.id",
  "execute unless data entity @s data.id run function stations:index",
]);
await fn("index", [
  "scoreboard players add #next stations.time 1",
  "execute store result entity @s data.id int 1 run scoreboard players get #next stations.time",
  "function stations:button with entity @s data",
]);
await fn("button", [
  '$data modify storage stations:book stops append value {id:$(id),button:{width:150,tooltip:"Make a ticket for 1 paper",action:{type:"minecraft:run_command",command:"/trigger tickets set $(id)"}}}',
  "data modify storage stations:book stops[-1].button.label set from entity @s data.name",
]);
await fn("forget", [
  "execute if data entity @s data.id run function stations:remove with entity @s data",
  "kill @s",
]);
await fn("remove", ["$data remove storage stations:book stops[{id:$(id)}]"]);

const action = (label: string, code: number) => ({
  label, width: 150, action: { type: "minecraft:run_command", command: `/trigger tickets set ${code}` },
});
const dialog = { type: "minecraft:multi_action", pause: false, can_close_with_escape: true };
const message = (contents: string) => ({ type: "minecraft:plain_message", contents, width: 300 });
const warn = (text: string) => `return run tellraw @s ${JSON.stringify({ text, color: "red" })}`;
await fn("trigger", [
  "scoreboard players operation #choice stations.time = @s tickets",
  "scoreboard players set @s tickets 0",
  "scoreboard players enable @s tickets",
  "execute if score #choice stations.time matches 1 run return run function stations:menu",
  "execute if score #choice stations.time matches 2 run return run function stations:new",
  "execute store result storage stations:io choice.id int 1 run scoreboard players get #choice stations.time",
  "function stations:choose with storage stations:io choice",
]);
await fn("choose", [
  `$execute unless data storage stations:book stops[{id:$(id)}] run ${warn("Station no longer listed. Open Tickets again.")}`,
  "data remove storage stations:io name",
  "$data modify storage stations:io name set from storage stations:book stops[{id:$(id)}].button.label",
  "function stations:issue/paper",
]);
await fn("menu", [
  scan,
  ...["paper", "hopper"].flatMap(item => [
    `data modify storage stations:io ${item} set value 0`,
    `execute if score @s sack.${item} matches 1.. store result storage stations:io ${item} int 1 run scoreboard players get @s sack.${item}`,
  ]),
  "function stations:header with storage stations:io",
  `execute unless data storage stations:book stops[0] run data modify storage stations:io menu.body append value ${JSON.stringify(message("No stations yet. Place a named hopper by the track."))}`,
  "data modify storage stations:io menu.actions append from storage stations:book stops[].button",
  "function stations:show with storage stations:io",
]);
await fn("header", [
  `$data modify storage stations:io menu set value ${JSON.stringify({
    ...dialog, title: "Minecart tickets", columns: 2,
    body: [message("Sack: $(paper) paper   •   $(hopper) hoppers   •   0 XP"),
      message("Choose a destination to spend 1 paper. Keep your ticket in your inventory.")],
    actions: [action("+ New station", 2), { label: "Done", width: 150 }],
  })}`,
]);
await fn("show", ["$dialog show @s $(menu)"]);

// Horizon escapes text inputs for a quoted SNBT string. Pass a compound, not the
// raw string, so macro expansion preserves quotes inside the name.
await fn("new", [
  `dialog show @s ${JSON.stringify({
    ...dialog, title: "New station", columns: 2,
    body: [message("Place the named hopper within 8 blocks of the track, on a solid block. Connect a comparator to your junction.")],
    inputs: [{ type: "minecraft:text", key: "station", label: "Station name", width: 300, max_length: 32 }],
    actions: [action("Back", 1), { label: "Make hopper · 1 hopper", width: 150, action: {
      type: "minecraft:dynamic/run_command", template: '/function stations:order {label:{text:"$(station)"}}',
    } }],
  })}`,
]);
await fn("order", [
  "$data modify storage stations:io input set value $(label)",
  'execute if data storage stations:io {input:{text:""}} run return run function stations:new',
  "data remove storage stations:io name",
  "data modify storage stations:io name set from storage stations:io input.text",
  "function stations:issue/hopper",
]);

// Stage an exact copy of the name on an invisible stand, as in sacks:loadout.
// Never overwrite a slot or debit for a failed transfer.
const stand = "@e[type=minecraft:armor_stand,tag=stations.counter,distance=..1,limit=1]";
for (const item of ["paper", "hopper"]) {
  await fn(`issue/${item}`, [
    `execute unless data storage stations:io name run ${warn("Missing station name. Open Tickets again.")}`,
    `execute unless score @s sack.${item} matches 1.. run ${warn(`You need 1 ${item} in your sack. Use Store all first.`)}`,
    `data modify storage stations:io stack set value {id:"minecraft:${item}",count:1,components:{}}`,
    'data modify storage stations:io stack.components."minecraft:custom_name" set from storage stations:io name',
    'summon minecraft:armor_stand ~ ~ ~ {Tags:["stations.counter"],Invisible:1b,Marker:1b,NoGravity:1b,Silent:1b,Invulnerable:1b}',
    `data modify entity ${stand} equipment.mainhand set from storage stations:io stack`,
    "scoreboard players set #given stations.time 0",
    `execute if items entity ${stand} weapon.mainhand minecraft:${item}[minecraft:custom_name] run function stations:issue/slot`,
    `item replace entity ${stand} weapon.mainhand with minecraft:air`,
    `kill ${stand}`,
    `execute unless score #given stations.time matches 1 run ${warn("Could not deliver. Leave an inventory slot free and try again.")}`,
    `scoreboard players remove @s sack.${item} 1`,
    `title @s actionbar ${JSON.stringify({text: item === "paper" ? "Ticket ready. Keep it in your inventory." : "Place the hopper beside the track to list the station.", color: "green"})}`,
  ]);
}
await fn("issue/slot", [
  ...Array.from({ length: 36 }, (_, i) =>
    `execute unless items entity @s container.${i} * run return run execute store success score #given stations.time run item replace entity @s container.${i} from entity ${stand} weapon.mainhand`),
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
  `execute unless block ~ ~ ~ minecraft:hopper run return run execute as ${STATION},distance=..0.4] run function stations:forget`,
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
