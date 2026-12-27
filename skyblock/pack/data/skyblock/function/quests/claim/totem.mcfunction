execute unless score @s sq.totem matches 1 run return 0
scoreboard players set @s sq.totem 2
experience add @s 250 points
scoreboard players add @s sq.coins 13
give @s minecraft:golden_apple 4
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
