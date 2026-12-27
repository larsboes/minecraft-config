execute unless score @s sq.beacon matches 1 run return 0
scoreboard players set @s sq.beacon 2
experience add @s 300 points
scoreboard players add @s sq.coins 15
give @s minecraft:diamond 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
