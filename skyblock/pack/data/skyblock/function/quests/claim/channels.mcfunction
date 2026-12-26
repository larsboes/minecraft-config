execute unless score @s sq.channels matches 1 run return 0
scoreboard players set @s sq.channels 2
experience add @s 90 points
scoreboard players add @s sq.coins 5
give @s ae2:fluix_glass_cable 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
