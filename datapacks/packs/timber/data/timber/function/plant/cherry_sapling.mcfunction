execute store success score #planted timber run clear @s minecraft:cherry_sapling 1
execute if score #planted timber matches 0 if score @s sack.cherry_sapling matches 1.. store success score #planted timber run scoreboard players remove @s sack.cherry_sapling 1
execute if score #planted timber matches 1 run setblock ~ ~ ~ minecraft:cherry_sapling
