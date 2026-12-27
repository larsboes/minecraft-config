execute unless score @s sq.end matches 1 run return 0
scoreboard players set @s sq.end 2
experience add @s 120 points
scoreboard players add @s sq.coins 6
give @s minecraft:shulker_shell 2
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
