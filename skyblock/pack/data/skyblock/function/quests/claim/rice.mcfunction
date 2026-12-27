execute unless score @s sq.rice matches 1 run return 0
scoreboard players set @s sq.rice 2
experience add @s 40 points
scoreboard players add @s sq.coins 2
give @s farmersdelight:tomato_sauce 4
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
