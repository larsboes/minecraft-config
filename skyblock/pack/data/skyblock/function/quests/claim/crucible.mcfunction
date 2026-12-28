execute unless score @s sq.crucible matches 1 run return 0
scoreboard players set @s sq.crucible 2
experience add @s 40 points
scoreboard players add @s sq.coins 2
give @s minecraft:magma_block 1
give @s minecraft:bucket 1
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
