execute unless score @s sq.stone matches 1 run return 0
scoreboard players set @s sq.stone 2
experience add @s 20 points
scoreboard players add @s sq.coins 1
give @s minecraft:bread 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
