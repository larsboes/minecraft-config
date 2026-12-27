execute unless score @s sq.netherite matches 1 run return 0
scoreboard players set @s sq.netherite 2
experience add @s 100 points
scoreboard players add @s sq.coins 5
give @s minecraft:gold_ingot 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
