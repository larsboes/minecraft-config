# generated from sacks.manifest.ts - do not edit
scoreboard players set #imported sacks.calc 0
scoreboard players set #chests sacks.calc 0
scoreboard players set #partial sacks.calc 0
scoreboard players set #x sacks.calc 0
execute at @s positioned ~-8 ~-4 ~-8 run function sacks:near/x
execute if score #chests sacks.calc matches 0 run title @s actionbar ["",{"text":"No chest with items within 8 blocks.","color":"gray"}]
execute if score #chests sacks.calc matches 1.. run title @s actionbar ["",{"text":"Imported ","color":"green"},{"score":{"name":"#imported","objective":"sacks.calc"},"color":"yellow"},{"text":" items from ","color":"green"},{"score":{"name":"#chests","objective":"sacks.calc"},"color":"yellow"},{"text":" chests.","color":"green"}]
execute if score #chests sacks.calc matches 20.. run tellraw @s {"text":"Imported from 20 chests: click Import nearby chests again for the rest.","color":"gold"}
execute if score #partial sacks.calc matches 1.. run tellraw @s [{"score":{"name":"#partial","objective":"sacks.calc"},"color":"gold"},{"text":" chests still hold items: filled shulker boxes, or kinds the sack has no room for.","color":"gold"}]
execute if score #imported sacks.calc matches 1.. at @s run playsound minecraft:item.bundle.insert player @s ~ ~ ~ 0.8 0.8
function sacks:view/vault
