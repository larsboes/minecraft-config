execute unless score @s sq.xtone_style matches 1 run return 0
scoreboard players set @s sq.xtone_style 2
experience add @s 40 points
scoreboard players add @s sq.coins 2
give @s xtonesreworked:xtone_tile 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
