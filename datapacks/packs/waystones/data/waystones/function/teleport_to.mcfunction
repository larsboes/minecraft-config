$execute in $(dimension) positioned $(x) $(y) $(z) unless block ~ ~ ~ minecraft:lodestone run return run tellraw @s {"text":"The target Lodestone is missing.","color":"red"}
$execute in $(dimension) positioned $(x) $(y) $(z) unless block ~ ~1 ~ minecraft:air unless block ~ ~1 ~ minecraft:cave_air run return run tellraw @s {"text":"The space above the target Lodestone is blocked.","color":"red"}
$execute in $(dimension) positioned $(x) $(y) $(z) unless block ~ ~2 ~ minecraft:air unless block ~ ~2 ~ minecraft:cave_air run return run tellraw @s {"text":"The space above the target Lodestone is blocked.","color":"red"}
$execute in $(dimension) positioned $(x) $(y) $(z) run tp @s ~ ~1 ~
scoreboard players add @s waystones.trips 1
playsound minecraft:block.portal.travel master @s ~ ~ ~ 0.5 1.2
particle minecraft:portal ~ ~1 ~ 0.5 0.5 0.5 0.1 50
title @s actionbar {"text":"Lodestone reached","color":"light_purple"}
