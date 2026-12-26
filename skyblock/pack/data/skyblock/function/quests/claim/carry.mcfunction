execute unless score @s sq.carry matches 1 run return 0
scoreboard players set @s sq.carry 2
experience add @s 40 points
give @s minecraft:chest 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
