execute unless score @s sq.shulker matches 1 run return 0
scoreboard players set @s sq.shulker 2
experience add @s 150 points
give @s minecraft:shulker_shell 2
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
