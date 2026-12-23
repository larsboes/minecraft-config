# generated from sacks.manifest.ts - do not edit
execute store result score #have sacks.calc run clear @s minecraft:ender_pearl 0
execute if score #have sacks.calc matches 16.. run return 0
execute unless score @s sack.ender_pearl matches 1.. run return 0
scoreboard players operation #n sacks.calc = #reserve sacks.calc
scoreboard players operation #n sacks.calc -= #have sacks.calc
scoreboard players operation #n sacks.calc < @s sack.ender_pearl
scoreboard players operation @s sack.ender_pearl -= #n sacks.calc
data modify storage sacks:tmp item set value "minecraft:ender_pearl"
execute store result storage sacks:tmp n int 1 run scoreboard players get #n sacks.calc
function sacks:give with storage sacks:tmp
