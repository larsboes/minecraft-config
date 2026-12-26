execute unless score @s sq.steel matches 1 run return 0
scoreboard players set @s sq.steel 2
experience add @s 60 points
give @s minecraft:coal 32
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
