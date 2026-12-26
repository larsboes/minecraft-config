execute unless score @s sq.enrichment matches 1 run return 0
scoreboard players set @s sq.enrichment 2
experience add @s 60 points
give @s minecraft:slime_ball 4
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
