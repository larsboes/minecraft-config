execute unless score @s sq.autocraft matches 1 run return 0
scoreboard players set @s sq.autocraft 2
experience add @s 90 points
give @s minecraft:glowstone 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
