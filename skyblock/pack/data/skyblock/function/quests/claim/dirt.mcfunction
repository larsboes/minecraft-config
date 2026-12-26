execute unless score @s sq.dirt matches 1 run return 0
scoreboard players set @s sq.dirt 2
experience add @s 20 points
scoreboard players add @s sq.coins 1
give @s minecraft:bone_meal 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
