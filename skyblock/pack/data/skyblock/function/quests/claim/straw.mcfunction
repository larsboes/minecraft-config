execute unless score @s sq.straw matches 1 run return 0
scoreboard players set @s sq.straw 2
experience add @s 30 points
give @s farmersdelight:rope 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
