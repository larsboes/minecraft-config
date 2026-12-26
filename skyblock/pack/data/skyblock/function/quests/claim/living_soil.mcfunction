execute unless score @s sq.living_soil matches 1 run return 0
scoreboard players set @s sq.living_soil 2
experience add @s 40 points
scoreboard players add @s sq.coins 2
give @s minecraft:slime_ball 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
