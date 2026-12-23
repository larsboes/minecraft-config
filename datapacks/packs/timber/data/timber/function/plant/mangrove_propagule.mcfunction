execute store success score #planted timber run clear @s minecraft:mangrove_propagule 1
execute if score #planted timber matches 0 if score @s sack.mangrove_propagule matches 1.. store success score #planted timber run scoreboard players remove @s sack.mangrove_propagule 1
execute if score #planted timber matches 1 run setblock ~ ~ ~ minecraft:mangrove_propagule
