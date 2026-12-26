execute unless score @s sq.cooking_pot matches 1 run return 0
scoreboard players set @s sq.cooking_pot 2
experience add @s 40 points
scoreboard players add @s sq.coins 2
give @s minecraft:bowl 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
