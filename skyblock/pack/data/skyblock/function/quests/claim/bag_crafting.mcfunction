execute unless score @s sq.bag_crafting matches 1 run return 0
scoreboard players set @s sq.bag_crafting 2
experience add @s 60 points
scoreboard players add @s sq.coins 3
give @s minecraft:iron_ingot 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
