execute unless score @s sq.furnace matches 1 run return 0
scoreboard players set @s sq.furnace 2
experience add @s 20 points
scoreboard players add @s sq.coins 1
give @s minecraft:charcoal 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
