# generated from sacks.manifest.ts - do not edit
execute store result score #have sacks.calc run clear @s minecraft:cobblestone 0
execute if score #have sacks.calc matches 16.. run return 0
execute unless score @s sack.cobblestone matches 1.. run return 0
scoreboard players operation #n sacks.calc = #reserve sacks.calc
scoreboard players operation #n sacks.calc -= #have sacks.calc
scoreboard players operation #n sacks.calc < @s sack.cobblestone
scoreboard players operation @s sack.cobblestone -= #n sacks.calc
data modify storage sacks:tmp item set value "minecraft:cobblestone"
execute store result storage sacks:tmp n int 1 run scoreboard players get #n sacks.calc
function sacks:give with storage sacks:tmp
