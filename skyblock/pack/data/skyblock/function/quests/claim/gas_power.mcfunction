execute unless score @s sq.gas_power matches 1 run return 0
scoreboard players set @s sq.gas_power 2
experience add @s 120 points
scoreboard players add @s sq.coins 6
give @s mekanism:bio_fuel 64
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
