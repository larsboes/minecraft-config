#!/usr/bin/env bun
/**
 * Emits pack.mcmeta and data/ tree for waystones pack.
 *
 * Run: bun generate.ts
 */

import { join } from "node:path";
import { writeFile } from "node:fs/promises";
import { createEmitter, createPackMeta, every } from "../../lib/datapack.ts";

const ROOT = new URL(".", import.meta.url).pathname;
const { clean, emit } = createEmitter(ROOT);

// Emit pack.mcmeta
const meta = createPackMeta("Lodestone Waystones — stand on a Lodestone with a tuned Compass to travel to its target");
await writeFile(join(ROOT, "pack.mcmeta"), JSON.stringify(meta, null, 2) + "\n");

// Clean data directory
await clean();

// Advancement for standing on Lodestone with compass
const advObj = {
  criteria: {
    stand_on_lodestone: {
      trigger: "minecraft:location",
      conditions: {
        player: {
            type: "minecraft:entity_properties",
            entity: "this",
            predicate: {
              "minecraft:stepping_on": {
                block: { blocks: "minecraft:lodestone" }
              },
              "minecraft:equipment": {
                mainhand: {
                  items: "minecraft:compass",
                  predicates: {
                    "minecraft:lodestone_tracker": {}
                  }
                }
              }
            }
          }
      }
    }
  },
  rewards: {
    function: "waystones:teleport"
  }
};

await emit("waystones/advancement/use_lodestone.json", advObj);

// Read the tuned compass target into command storage, then hand it to a macro.
const tpFunc = `
execute unless data entity @s SelectedItem.components."minecraft:lodestone_tracker".target run tellraw @s {"text":"This compass has no Lodestone target.","color":"red"}
execute unless data entity @s SelectedItem.components."minecraft:lodestone_tracker".target run return 0

data modify storage waystones:target dimension set from entity @s SelectedItem.components."minecraft:lodestone_tracker".target.dimension
execute store result storage waystones:target x int 1 run data get entity @s SelectedItem.components."minecraft:lodestone_tracker".target.pos[0]
execute store result storage waystones:target y int 1 run data get entity @s SelectedItem.components."minecraft:lodestone_tracker".target.pos[1]
execute store result storage waystones:target z int 1 run data get entity @s SelectedItem.components."minecraft:lodestone_tracker".target.pos[2]
function waystones:teleport_to with storage waystones:target
`;

await emit("waystones/function/teleport.mcfunction", tpFunc.trim());

await emit("waystones/function/teleport_to.mcfunction", `
$execute in $(dimension) positioned $(x) $(y) $(z) unless block ~ ~ ~ minecraft:lodestone run return run tellraw @s {"text":"The target Lodestone is missing.","color":"red"}
$execute in $(dimension) positioned $(x) $(y) $(z) unless block ~ ~1 ~ minecraft:air unless block ~ ~1 ~ minecraft:cave_air run return run tellraw @s {"text":"The space above the target Lodestone is blocked.","color":"red"}
$execute in $(dimension) positioned $(x) $(y) $(z) unless block ~ ~2 ~ minecraft:air unless block ~ ~2 ~ minecraft:cave_air run return run tellraw @s {"text":"The space above the target Lodestone is blocked.","color":"red"}
$execute in $(dimension) positioned $(x) $(y) $(z) run tp @s ~ ~1 ~
scoreboard players add @s waystones.trips 1
playsound minecraft:block.portal.travel master @s ~ ~ ~ 0.5 1.2
particle minecraft:portal ~ ~1 ~ 0.5 0.5 0.5 0.1 50
title @s actionbar {"text":"Lodestone reached","color":"light_purple"}
`.trim());

// Re-arms the advancement once the player leaves the Lodestone or puts the compass away.
await emit("waystones/function/rearm.mcfunction", `
${every("waystones:rearm", 4)}
execute as @a[advancements={waystones:use_lodestone=true}] at @s unless block ~ ~-1 ~ minecraft:lodestone run advancement revoke @s only waystones:use_lodestone
execute as @a[advancements={waystones:use_lodestone=true}] unless items entity @s weapon.mainhand minecraft:compass[minecraft:lodestone_tracker] run advancement revoke @s only waystones:use_lodestone
`.trim());

// Trips per player. The Quest Book reads it.
await emit("waystones/function/load.mcfunction", [
  "scoreboard objectives add waystones.trips dummy",
  every("waystones:rearm", 4),
].join("\n"));
await emit("minecraft/tags/function/load.json", { values: ["waystones:load"] });

console.log("Generated waystones pack files successfully.");
