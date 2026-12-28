execute unless score @s sq.purify matches 1 run return 0
scoreboard players set @s sq.purify 2
experience add @s 120 points
scoreboard players add @s sq.coins 6
give @s minecraft:raw_gold 32
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
