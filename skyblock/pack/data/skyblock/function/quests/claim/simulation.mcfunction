execute unless score @s sq.simulation matches 1 run return 0
scoreboard players set @s sq.simulation 2
experience add @s 150 points
scoreboard players add @s sq.coins 8
give @s hostilenetworks:prediction_matrix 32
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
