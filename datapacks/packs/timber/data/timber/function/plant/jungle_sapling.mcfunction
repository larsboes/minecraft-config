execute store success score #planted timber run clear @s minecraft:jungle_sapling 1
execute if score #planted timber matches 0 if score @s sack.jungle_sapling matches 1.. store success score #planted timber run scoreboard players remove @s sack.jungle_sapling 1
execute if score #planted timber matches 1 run setblock ~ ~ ~ minecraft:jungle_sapling
