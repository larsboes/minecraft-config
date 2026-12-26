execute unless score @s sq.sponge matches 1 run return 0
scoreboard players set @s sq.sponge 2
experience add @s 100 points
scoreboard players add @s sq.coins 5
give @s minecraft:wet_sponge 2
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
