execute unless score @s sq.crusher matches 1 run return 0
scoreboard players set @s sq.crusher 2
experience add @s 60 points
give @s minecraft:iron_ingot 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
