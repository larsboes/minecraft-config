execute unless score @s sq.factory_style matches 1 run return 0
scoreboard players set @s sq.factory_style 2
experience add @s 40 points
scoreboard players add @s sq.coins 2
give @s factory_blocks:factory 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
