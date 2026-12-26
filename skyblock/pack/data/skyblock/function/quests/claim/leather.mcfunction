execute unless score @s sq.leather matches 1 run return 0
scoreboard players set @s sq.leather 2
experience add @s 40 points
give @s minecraft:golden_carrot 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
