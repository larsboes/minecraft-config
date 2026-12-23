# generated from sacks.manifest.ts - do not edit
scoreboard players set #imported sacks.calc 0
scoreboard players set #boxes sacks.calc 0
kill @e[type=minecraft:armor_stand,tag=sacks.box]
execute at @s run summon minecraft:armor_stand ~ ~ ~ {Tags:["sacks.box"],Invisible:1b,Marker:1b,NoGravity:1b,Silent:1b,Invulnerable:1b}
execute if items entity @s hotbar.0 #minecraft:shulker_boxes run function sacks:import/box {slot:"hotbar.0"}
execute if items entity @s hotbar.1 #minecraft:shulker_boxes run function sacks:import/box {slot:"hotbar.1"}
execute if items entity @s hotbar.2 #minecraft:shulker_boxes run function sacks:import/box {slot:"hotbar.2"}
execute if items entity @s hotbar.3 #minecraft:shulker_boxes run function sacks:import/box {slot:"hotbar.3"}
execute if items entity @s hotbar.4 #minecraft:shulker_boxes run function sacks:import/box {slot:"hotbar.4"}
execute if items entity @s hotbar.5 #minecraft:shulker_boxes run function sacks:import/box {slot:"hotbar.5"}
execute if items entity @s hotbar.6 #minecraft:shulker_boxes run function sacks:import/box {slot:"hotbar.6"}
execute if items entity @s hotbar.7 #minecraft:shulker_boxes run function sacks:import/box {slot:"hotbar.7"}
execute if items entity @s hotbar.8 #minecraft:shulker_boxes run function sacks:import/box {slot:"hotbar.8"}
execute if items entity @s inventory.0 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.0"}
execute if items entity @s inventory.1 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.1"}
execute if items entity @s inventory.2 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.2"}
execute if items entity @s inventory.3 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.3"}
execute if items entity @s inventory.4 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.4"}
execute if items entity @s inventory.5 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.5"}
execute if items entity @s inventory.6 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.6"}
execute if items entity @s inventory.7 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.7"}
execute if items entity @s inventory.8 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.8"}
execute if items entity @s inventory.9 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.9"}
execute if items entity @s inventory.10 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.10"}
execute if items entity @s inventory.11 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.11"}
execute if items entity @s inventory.12 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.12"}
execute if items entity @s inventory.13 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.13"}
execute if items entity @s inventory.14 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.14"}
execute if items entity @s inventory.15 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.15"}
execute if items entity @s inventory.16 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.16"}
execute if items entity @s inventory.17 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.17"}
execute if items entity @s inventory.18 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.18"}
execute if items entity @s inventory.19 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.19"}
execute if items entity @s inventory.20 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.20"}
execute if items entity @s inventory.21 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.21"}
execute if items entity @s inventory.22 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.22"}
execute if items entity @s inventory.23 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.23"}
execute if items entity @s inventory.24 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.24"}
execute if items entity @s inventory.25 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.25"}
execute if items entity @s inventory.26 #minecraft:shulker_boxes run function sacks:import/box {slot:"inventory.26"}
execute if items entity @s enderchest.0 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.0"}
execute if items entity @s enderchest.0 * unless items entity @s enderchest.0 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:0,slot:"enderchest.0"}
execute if items entity @s enderchest.1 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.1"}
execute if items entity @s enderchest.1 * unless items entity @s enderchest.1 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:1,slot:"enderchest.1"}
execute if items entity @s enderchest.2 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.2"}
execute if items entity @s enderchest.2 * unless items entity @s enderchest.2 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:2,slot:"enderchest.2"}
execute if items entity @s enderchest.3 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.3"}
execute if items entity @s enderchest.3 * unless items entity @s enderchest.3 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:3,slot:"enderchest.3"}
execute if items entity @s enderchest.4 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.4"}
execute if items entity @s enderchest.4 * unless items entity @s enderchest.4 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:4,slot:"enderchest.4"}
execute if items entity @s enderchest.5 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.5"}
execute if items entity @s enderchest.5 * unless items entity @s enderchest.5 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:5,slot:"enderchest.5"}
execute if items entity @s enderchest.6 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.6"}
execute if items entity @s enderchest.6 * unless items entity @s enderchest.6 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:6,slot:"enderchest.6"}
execute if items entity @s enderchest.7 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.7"}
execute if items entity @s enderchest.7 * unless items entity @s enderchest.7 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:7,slot:"enderchest.7"}
execute if items entity @s enderchest.8 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.8"}
execute if items entity @s enderchest.8 * unless items entity @s enderchest.8 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:8,slot:"enderchest.8"}
execute if items entity @s enderchest.9 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.9"}
execute if items entity @s enderchest.9 * unless items entity @s enderchest.9 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:9,slot:"enderchest.9"}
execute if items entity @s enderchest.10 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.10"}
execute if items entity @s enderchest.10 * unless items entity @s enderchest.10 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:10,slot:"enderchest.10"}
execute if items entity @s enderchest.11 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.11"}
execute if items entity @s enderchest.11 * unless items entity @s enderchest.11 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:11,slot:"enderchest.11"}
execute if items entity @s enderchest.12 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.12"}
execute if items entity @s enderchest.12 * unless items entity @s enderchest.12 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:12,slot:"enderchest.12"}
execute if items entity @s enderchest.13 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.13"}
execute if items entity @s enderchest.13 * unless items entity @s enderchest.13 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:13,slot:"enderchest.13"}
execute if items entity @s enderchest.14 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.14"}
execute if items entity @s enderchest.14 * unless items entity @s enderchest.14 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:14,slot:"enderchest.14"}
execute if items entity @s enderchest.15 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.15"}
execute if items entity @s enderchest.15 * unless items entity @s enderchest.15 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:15,slot:"enderchest.15"}
execute if items entity @s enderchest.16 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.16"}
execute if items entity @s enderchest.16 * unless items entity @s enderchest.16 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:16,slot:"enderchest.16"}
execute if items entity @s enderchest.17 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.17"}
execute if items entity @s enderchest.17 * unless items entity @s enderchest.17 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:17,slot:"enderchest.17"}
execute if items entity @s enderchest.18 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.18"}
execute if items entity @s enderchest.18 * unless items entity @s enderchest.18 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:18,slot:"enderchest.18"}
execute if items entity @s enderchest.19 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.19"}
execute if items entity @s enderchest.19 * unless items entity @s enderchest.19 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:19,slot:"enderchest.19"}
execute if items entity @s enderchest.20 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.20"}
execute if items entity @s enderchest.20 * unless items entity @s enderchest.20 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:20,slot:"enderchest.20"}
execute if items entity @s enderchest.21 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.21"}
execute if items entity @s enderchest.21 * unless items entity @s enderchest.21 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:21,slot:"enderchest.21"}
execute if items entity @s enderchest.22 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.22"}
execute if items entity @s enderchest.22 * unless items entity @s enderchest.22 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:22,slot:"enderchest.22"}
execute if items entity @s enderchest.23 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.23"}
execute if items entity @s enderchest.23 * unless items entity @s enderchest.23 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:23,slot:"enderchest.23"}
execute if items entity @s enderchest.24 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.24"}
execute if items entity @s enderchest.24 * unless items entity @s enderchest.24 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:24,slot:"enderchest.24"}
execute if items entity @s enderchest.25 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.25"}
execute if items entity @s enderchest.25 * unless items entity @s enderchest.25 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:25,slot:"enderchest.25"}
execute if items entity @s enderchest.26 #minecraft:shulker_boxes run function sacks:import/box {slot:"enderchest.26"}
execute if items entity @s enderchest.26 * unless items entity @s enderchest.26 #minecraft:shulker_boxes run function sacks:import/ender_slot {nbt:26,slot:"enderchest.26"}
kill @e[type=minecraft:armor_stand,tag=sacks.box]
execute if score #imported sacks.calc matches 0 run title @s actionbar ["",{"text":"Nothing to import: what is left is unique (enchanted, named) or has no room.","color":"gray"}]
execute if score #imported sacks.calc matches 1.. run title @s actionbar ["",{"text":"Imported ","color":"green"},{"score":{"name":"#imported","objective":"sacks.calc"},"color":"yellow"},{"text":" items; ","color":"green"},{"score":{"name":"#boxes","objective":"sacks.calc"},"color":"yellow"},{"text":" boxes emptied and stored.","color":"green"}]
execute if score #imported sacks.calc matches 1.. run playsound minecraft:item.bundle.insert player @s ~ ~ ~ 0.8 0.8
function sacks:view/vault
