execute unless score @s sq.cell_4k matches 1 run return 0
scoreboard players set @s sq.cell_4k 2
experience add @s 90 points
scoreboard players add @s sq.coins 5
give @s minecraft:quartz 32
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
