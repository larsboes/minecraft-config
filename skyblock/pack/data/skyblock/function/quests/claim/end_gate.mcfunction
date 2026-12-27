execute unless score @s sq.end_gate matches 1 run return 0
scoreboard players set @s sq.end_gate 2
experience add @s 120 points
scoreboard players add @s sq.coins 6
give @s minecraft:ender_pearl 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
