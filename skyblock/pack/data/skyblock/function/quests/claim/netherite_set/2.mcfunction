execute unless score @s sq.netherite_set matches 1 run return 0
scoreboard players set @s sq.netherite_set 2
experience add @s 300 points
scoreboard players add @s sq.coins 15
give @s minecraft:netherite_ingot 2
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
