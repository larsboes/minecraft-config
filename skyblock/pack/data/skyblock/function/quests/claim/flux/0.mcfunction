execute unless score @s sq.flux matches 1 run return 0
scoreboard players set @s sq.flux 2
experience add @s 150 points
scoreboard players add @s sq.coins 8
give @s fluxnetworks:flux_core 4
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
