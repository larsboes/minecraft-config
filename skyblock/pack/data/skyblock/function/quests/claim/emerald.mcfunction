execute unless score @s sq.emerald matches 1 run return 0
scoreboard players set @s sq.emerald 2
experience add @s 100 points
give @s minecraft:golden_carrot 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
