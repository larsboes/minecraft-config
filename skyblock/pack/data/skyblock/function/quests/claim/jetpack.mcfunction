execute unless score @s sq.jetpack matches 1 run return 0
scoreboard players set @s sq.jetpack 2
experience add @s 120 points
give @s minecraft:feather 32
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
