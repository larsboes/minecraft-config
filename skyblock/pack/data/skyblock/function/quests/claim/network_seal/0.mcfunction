execute unless score @s sq.network_seal matches 1 run return 0
scoreboard players set @s sq.network_seal 2
experience add @s 300 points
scoreboard players add @s sq.coins 15
give @s minecraft:experience_bottle 32
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
