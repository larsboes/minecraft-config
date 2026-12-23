# generated from sacks.manifest.ts - do not edit
scoreboard players operation #from sacks.calc = #need0 sacks.calc
scoreboard players operation #from sacks.calc < @s sack.iron_ingot
scoreboard players operation @s sack.iron_ingot -= #from sacks.calc
scoreboard players operation #need0 sacks.calc -= #from sacks.calc
data modify storage sacks:tmp item set value "minecraft:iron_ingot"
execute store result storage sacks:tmp n int 1 run scoreboard players get #need0 sacks.calc
execute if score #need0 sacks.calc matches 1.. run function sacks:take with storage sacks:tmp
scoreboard players operation #from sacks.calc = #need1 sacks.calc
scoreboard players operation #from sacks.calc < @s sack.gold_ingot
scoreboard players operation @s sack.gold_ingot -= #from sacks.calc
scoreboard players operation #need1 sacks.calc -= #from sacks.calc
data modify storage sacks:tmp item set value "minecraft:gold_ingot"
execute store result storage sacks:tmp n int 1 run scoreboard players get #need1 sacks.calc
execute if score #need1 sacks.calc matches 1.. run function sacks:take with storage sacks:tmp
scoreboard players operation #from sacks.calc = #need2 sacks.calc
scoreboard players operation #from sacks.calc < @s sack.diamond
scoreboard players operation @s sack.diamond -= #from sacks.calc
scoreboard players operation #need2 sacks.calc -= #from sacks.calc
data modify storage sacks:tmp item set value "minecraft:diamond"
execute store result storage sacks:tmp n int 1 run scoreboard players get #need2 sacks.calc
execute if score #need2 sacks.calc matches 1.. run function sacks:take with storage sacks:tmp
