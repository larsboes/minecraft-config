execute unless score @s sq.machine_core matches 1 run return 0
scoreboard players set @s sq.machine_core 2
experience add @s 300 points
scoreboard players add @s sq.coins 15
give @s minecraft:experience_bottle 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
