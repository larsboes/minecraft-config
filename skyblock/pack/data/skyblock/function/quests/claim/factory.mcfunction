execute unless score @s sq.factory matches 1 run return 0
scoreboard players set @s sq.factory 2
experience add @s 90 points
give @s mekanism:alloy_infused 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
