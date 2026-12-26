execute unless score @s sq.star matches 1 run return 0
scoreboard players set @s sq.star 2
experience add @s 500 points
scoreboard players add @s sq.coins 25
give @s minecraft:nether_star 1
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
