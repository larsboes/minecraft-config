execute unless score @s sq.honey matches 1 run return 0
scoreboard players set @s sq.honey 2
experience add @s 100 points
give @s minecraft:honey_bottle 4
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
