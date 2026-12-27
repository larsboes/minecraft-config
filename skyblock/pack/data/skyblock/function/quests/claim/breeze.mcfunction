execute unless score @s sq.breeze matches 1 run return 0
scoreboard players set @s sq.breeze 2
experience add @s 120 points
scoreboard players add @s sq.coins 6
give @s minecraft:wind_charge 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
