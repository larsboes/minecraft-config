execute unless score @s sq.mega_torch matches 1 run return 0
scoreboard players set @s sq.mega_torch 2
experience add @s 60 points
scoreboard players add @s sq.coins 3
give @s minecraft:torch 64
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
