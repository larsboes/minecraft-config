execute unless score @s sq.smelter matches 1 run return 0
scoreboard players set @s sq.smelter 2
experience add @s 60 points
give @s minecraft:glass 32
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
