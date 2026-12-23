# generated from sacks.manifest.ts - do not edit
execute if score @s sack.u_smelter matches 1 run return 0
execute store result score #ok sacks.calc run function sacks:check/smelter
execute unless score #ok sacks.calc matches 1 run title @s actionbar ["",{"text":"Not enough materials yet: the red costs are missing.","color":"red"}]
execute unless score #ok sacks.calc matches 1 run return run playsound minecraft:entity.villager.no player @s ~ ~ ~ 0.5 1.2
scoreboard players operation #from sacks.calc = #need0 sacks.calc
scoreboard players operation #from sacks.calc < @s sack.iron_ingot
scoreboard players operation @s sack.iron_ingot -= #from sacks.calc
scoreboard players operation #need0 sacks.calc -= #from sacks.calc
data modify storage sacks:tmp item set value "minecraft:iron_ingot"
execute store result storage sacks:tmp n int 1 run scoreboard players get #need0 sacks.calc
execute if score #need0 sacks.calc matches 1.. run function sacks:take with storage sacks:tmp
scoreboard players operation #from sacks.calc = #need1 sacks.calc
scoreboard players operation #from sacks.calc < @s sack.smooth_stone
scoreboard players operation @s sack.smooth_stone -= #from sacks.calc
scoreboard players operation #need1 sacks.calc -= #from sacks.calc
data modify storage sacks:tmp item set value "minecraft:smooth_stone"
execute store result storage sacks:tmp n int 1 run scoreboard players get #need1 sacks.calc
execute if score #need1 sacks.calc matches 1.. run function sacks:take with storage sacks:tmp
data modify storage sacks:tmp item set value "minecraft:furnace"
execute store result storage sacks:tmp n int 1 run scoreboard players get #need2 sacks.calc
execute if score #need2 sacks.calc matches 1.. run function sacks:take with storage sacks:tmp
scoreboard players set @s sack.u_smelter 1
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.2
title @s actionbar ["",{"text":"Unlocked: ","color":"green"},{"object":"atlas","sprite":"block/furnace_side"},{"text":" Smelter","color":"gold"}]
