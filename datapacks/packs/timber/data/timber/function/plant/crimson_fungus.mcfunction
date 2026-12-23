execute store success score #planted timber run clear @s minecraft:crimson_fungus 1
execute if score #planted timber matches 0 if score @s sack.crimson_fungus matches 1.. store success score #planted timber run scoreboard players remove @s sack.crimson_fungus 1
execute if score #planted timber matches 1 run setblock ~ ~ ~ minecraft:crimson_fungus
