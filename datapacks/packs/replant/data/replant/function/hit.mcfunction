scoreboard players set @s replant.crops 1
execute if score @s replant.mined.wheat matches 1.. as @e[type=minecraft:item,distance=..8,tag=!replant.seen] if items entity @s contents minecraft:wheat_seeds at @s align xyz if block ~ ~ ~ #minecraft:air if block ~ ~-1 ~ minecraft:farmland run function replant:replant/wheat
execute if score @s replant.mined.carrots matches 1.. as @e[type=minecraft:item,distance=..8,tag=!replant.seen] if items entity @s contents minecraft:carrot at @s align xyz if block ~ ~ ~ #minecraft:air if block ~ ~-1 ~ minecraft:farmland run function replant:replant/carrots
execute if score @s replant.mined.potatoes matches 1.. as @e[type=minecraft:item,distance=..8,tag=!replant.seen] if items entity @s contents minecraft:potato at @s align xyz if block ~ ~ ~ #minecraft:air if block ~ ~-1 ~ minecraft:farmland run function replant:replant/potatoes
execute if score @s replant.mined.beetroots matches 1.. as @e[type=minecraft:item,distance=..8,tag=!replant.seen] if items entity @s contents minecraft:beetroot_seeds at @s align xyz if block ~ ~ ~ #minecraft:air if block ~ ~-1 ~ minecraft:farmland run function replant:replant/beetroots
execute if score @s replant.mined.nether_wart matches 1.. as @e[type=minecraft:item,distance=..8,tag=!replant.seen] if items entity @s contents minecraft:nether_wart at @s align xyz if block ~ ~ ~ #minecraft:air if block ~ ~-1 ~ minecraft:soul_sand run function replant:replant/nether_wart
scoreboard players reset @s replant.mined.wheat
scoreboard players reset @s replant.mined.carrots
scoreboard players reset @s replant.mined.potatoes
scoreboard players reset @s replant.mined.beetroots
scoreboard players reset @s replant.mined.nether_wart
