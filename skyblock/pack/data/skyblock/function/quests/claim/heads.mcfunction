execute unless score @s sq.heads matches 1 run return 0
scoreboard players set @s sq.heads 2
experience add @s 200 points
scoreboard players add @s sq.coins 10
give @s minecraft:tnt 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
