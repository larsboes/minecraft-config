execute unless score @s sq.bio matches 1 run return 0
scoreboard players set @s sq.bio 2
experience add @s 90 points
give @s mekanism:bio_fuel 32
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
