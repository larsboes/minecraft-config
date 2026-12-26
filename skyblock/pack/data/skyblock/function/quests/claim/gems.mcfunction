execute unless score @s sq.gems matches 1 run return 0
scoreboard players set @s sq.gems 2
experience add @s 200 points
give @s minecraft:experience_bottle 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
