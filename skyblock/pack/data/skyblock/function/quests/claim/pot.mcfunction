execute unless score @s sq.pot matches 1 run return 0
scoreboard players set @s sq.pot 2
experience add @s 40 points
give @s minecraft:clay_ball 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
