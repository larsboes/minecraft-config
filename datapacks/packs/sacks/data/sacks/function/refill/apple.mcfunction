# generated from sacks.manifest.ts - do not edit
execute store result score #have sacks.calc run clear @s minecraft:apple 0
execute if score #have sacks.calc matches 16.. run return 0
execute unless score @s sack.apple matches 1.. run return 0
scoreboard players operation #n sacks.calc = #reserve sacks.calc
scoreboard players operation #n sacks.calc -= #have sacks.calc
scoreboard players operation #n sacks.calc < @s sack.apple
scoreboard players operation @s sack.apple -= #n sacks.calc
data modify storage sacks:tmp item set value "minecraft:apple"
execute store result storage sacks:tmp n int 1 run scoreboard players get #n sacks.calc
function sacks:give with storage sacks:tmp
