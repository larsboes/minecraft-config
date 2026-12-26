execute unless score @s sq.skull matches 1 run return 0
scoreboard players set @s sq.skull 2
experience add @s 150 points
give @s minecraft:golden_apple 4
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
