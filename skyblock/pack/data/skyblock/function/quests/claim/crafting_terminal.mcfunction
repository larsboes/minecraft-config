execute unless score @s sq.crafting_terminal matches 1 run return 0
scoreboard players set @s sq.crafting_terminal 2
experience add @s 60 points
give @s minecraft:chest 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
