execute unless score @s sq.cell_16k matches 1 run return 0
scoreboard players set @s sq.cell_16k 2
experience add @s 120 points
give @s minecraft:quartz_block 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
