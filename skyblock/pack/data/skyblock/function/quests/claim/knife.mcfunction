execute unless score @s sq.knife matches 1 run return 0
scoreboard players set @s sq.knife 2
experience add @s 30 points
scoreboard players add @s sq.coins 2
give @s minecraft:apple 4
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
