execute unless score @s sq.powah_cell matches 1 run return 0
scoreboard players set @s sq.powah_cell 2
experience add @s 60 points
scoreboard players add @s sq.coins 3
give @s powah:energy_cable_starter 12
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
