execute unless score @s sq.burger matches 1 run return 0
scoreboard players set @s sq.burger 2
experience add @s 60 points
give @s farmersdelight:hamburger 4
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
