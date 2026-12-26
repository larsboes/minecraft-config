execute unless score @s sq.pickup matches 1 run return 0
scoreboard players set @s sq.pickup 2
experience add @s 60 points
give @s minecraft:slime_ball 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
