execute unless score @s sq.bigger_chest matches 1 run return 0
scoreboard players set @s sq.bigger_chest 2
experience add @s 50 points
give @s minecraft:copper_ingot 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
