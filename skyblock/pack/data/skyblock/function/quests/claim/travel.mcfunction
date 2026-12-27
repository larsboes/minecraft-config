execute unless score @s sq.travel matches 1 run return 0
scoreboard players set @s sq.travel 2
experience add @s 40 points
scoreboard players add @s sq.coins 2
give @s minecraft:bread 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
