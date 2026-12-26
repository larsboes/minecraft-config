execute unless score @s sq.island matches 1 run return 0
scoreboard players set @s sq.island 2
experience add @s 40 points
give @s minecraft:lead 2
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
