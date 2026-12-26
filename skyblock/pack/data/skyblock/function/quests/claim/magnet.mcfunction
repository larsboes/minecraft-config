execute unless score @s sq.magnet matches 1 run return 0
scoreboard players set @s sq.magnet 2
experience add @s 120 points
give @s minecraft:ender_pearl 4
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
