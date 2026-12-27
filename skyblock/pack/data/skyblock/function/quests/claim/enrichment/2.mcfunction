execute unless score @s sq.enrichment matches 1 run return 0
scoreboard players set @s sq.enrichment 2
experience add @s 60 points
scoreboard players add @s sq.coins 3
give @s mekanism:alloy_infused 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
