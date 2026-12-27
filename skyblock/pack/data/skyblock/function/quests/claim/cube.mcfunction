execute unless score @s sq.cube matches 1 run return 0
scoreboard players set @s sq.cube 2
experience add @s 90 points
scoreboard players add @s sq.coins 5
give @s minecraft:experience_bottle 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
