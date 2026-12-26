execute unless score @s sq.cable matches 1 run return 0
scoreboard players set @s sq.cable 2
experience add @s 60 points
give @s minecraft:redstone 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
