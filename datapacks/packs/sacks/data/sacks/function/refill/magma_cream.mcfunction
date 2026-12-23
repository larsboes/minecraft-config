# generated from sacks.manifest.ts - do not edit
execute store result score #have sacks.calc run clear @s minecraft:magma_cream 0
execute if score #have sacks.calc matches 16.. run return 0
execute unless score @s sack.magma_cream matches 1.. run return 0
scoreboard players operation #n sacks.calc = #reserve sacks.calc
scoreboard players operation #n sacks.calc -= #have sacks.calc
scoreboard players operation #n sacks.calc < @s sack.magma_cream
scoreboard players operation @s sack.magma_cream -= #n sacks.calc
data modify storage sacks:tmp item set value "minecraft:magma_cream"
execute store result storage sacks:tmp n int 1 run scoreboard players get #n sacks.calc
function sacks:give with storage sacks:tmp
