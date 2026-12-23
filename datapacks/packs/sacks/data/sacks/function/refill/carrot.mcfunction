# generated from sacks.manifest.ts - do not edit
execute store result score #have sacks.calc run clear @s minecraft:carrot 0
execute if score #have sacks.calc matches 16.. run return 0
execute unless score @s sack.carrot matches 1.. run return 0
scoreboard players operation #n sacks.calc = #reserve sacks.calc
scoreboard players operation #n sacks.calc -= #have sacks.calc
scoreboard players operation #n sacks.calc < @s sack.carrot
scoreboard players operation @s sack.carrot -= #n sacks.calc
data modify storage sacks:tmp item set value "minecraft:carrot"
execute store result storage sacks:tmp n int 1 run scoreboard players get #n sacks.calc
function sacks:give with storage sacks:tmp
