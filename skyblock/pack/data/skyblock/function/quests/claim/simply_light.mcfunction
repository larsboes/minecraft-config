execute unless score @s sq.simply_light matches 1 run return 0
scoreboard players set @s sq.simply_light 2
experience add @s 40 points
scoreboard players add @s sq.coins 2
give @s simplylight:illuminant_block 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
