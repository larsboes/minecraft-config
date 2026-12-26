execute unless score @s sq.atomic matches 1 run return 0
scoreboard players set @s sq.atomic 2
experience add @s 120 points
scoreboard players add @s sq.coins 6
give @s mekanism:alloy_reinforced 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
