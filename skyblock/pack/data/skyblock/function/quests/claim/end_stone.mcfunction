execute unless score @s sq.end_stone matches 1 run return 0
scoreboard players set @s sq.end_stone 2
experience add @s 120 points
give @s minecraft:end_rod 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
