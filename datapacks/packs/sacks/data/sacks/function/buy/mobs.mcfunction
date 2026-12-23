# generated from sacks.manifest.ts - do not edit
execute if score @s sack.u_mobs matches 1 run return 0
execute store result score #ok sacks.calc run function sacks:check/mobs
execute unless score #ok sacks.calc matches 1 run title @s actionbar ["",{"text":"Not enough materials yet: the red costs are missing.","color":"red"}]
execute unless score #ok sacks.calc matches 1 run return run playsound minecraft:entity.villager.no player @s ~ ~ ~ 0.5 1.2
scoreboard players operation #from sacks.calc = #need0 sacks.calc
scoreboard players operation #from sacks.calc < @s sack.bone
scoreboard players operation @s sack.bone -= #from sacks.calc
scoreboard players operation #need0 sacks.calc -= #from sacks.calc
data modify storage sacks:tmp item set value "minecraft:bone"
execute store result storage sacks:tmp n int 1 run scoreboard players get #need0 sacks.calc
execute if score #need0 sacks.calc matches 1.. run function sacks:take with storage sacks:tmp
scoreboard players operation #from sacks.calc = #need1 sacks.calc
scoreboard players operation #from sacks.calc < @s sack.string
scoreboard players operation @s sack.string -= #from sacks.calc
scoreboard players operation #need1 sacks.calc -= #from sacks.calc
data modify storage sacks:tmp item set value "minecraft:string"
execute store result storage sacks:tmp n int 1 run scoreboard players get #need1 sacks.calc
execute if score #need1 sacks.calc matches 1.. run function sacks:take with storage sacks:tmp
scoreboard players set @s sack.u_mobs 1
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.2
title @s actionbar ["",{"text":"Unlocked: ","color":"green"},{"object":"atlas","sprite":"item/bone"},{"text":" Mob Drops page","color":"gold"}]
