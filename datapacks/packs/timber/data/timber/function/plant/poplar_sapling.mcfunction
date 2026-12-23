execute store success score #planted timber run clear @s minecraft:poplar_sapling 1
execute if score #planted timber matches 0 if score @s sack.poplar_sapling matches 1.. store success score #planted timber run scoreboard players remove @s sack.poplar_sapling 1
execute if score #planted timber matches 1 run setblock ~ ~ ~ minecraft:poplar_sapling
