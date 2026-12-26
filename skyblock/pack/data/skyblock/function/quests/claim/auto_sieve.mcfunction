execute unless score @s sq.auto_sieve matches 1 run return 0
scoreboard players set @s sq.auto_sieve 2
experience add @s 60 points
give @s minecraft:hopper 4
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
