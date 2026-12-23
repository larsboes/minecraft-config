# generated from sacks.manifest.ts - do not edit
execute if score @s sack.tier matches 11.. run return 0
execute store result score #ok sacks.calc run function sacks:check/capacity
execute unless score #ok sacks.calc matches 1 run title @s actionbar ["",{"text":"Not enough materials yet: the red costs are missing.","color":"red"}]
execute unless score #ok sacks.calc matches 1 run return run playsound minecraft:entity.villager.no player @s ~ ~ ~ 0.5 1.2
execute if score @s sack.tier matches 1 run function sacks:pay/tier2
execute if score @s sack.tier matches 2.. run function sacks:pay/tier3
scoreboard players add @s sack.tier 1
function sacks:set_cap
playsound minecraft:block.anvil.use player @s ~ ~ ~ 0.6 1.4
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.5 1.6
title @s actionbar ["",{"text":"Sack upgraded to tier ","color":"green"},{"score":{"name":"@s","objective":"sack.tier"},"color":"gold"},{"text":": ","color":"green"},{"score":{"name":"@s","objective":"sack.cap"},"color":"gold"},{"text":" of each material.","color":"green"}]
