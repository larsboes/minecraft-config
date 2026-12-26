execute unless score @s sq.ender matches 1 run return 0
scoreboard players set @s sq.ender 2
experience add @s 120 points
scoreboard players add @s sq.coins 6
give @s minecraft:arrow 32
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
