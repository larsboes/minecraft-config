execute unless score @s sq.inscriber matches 1 run return 0
scoreboard players set @s sq.inscriber 2
experience add @s 90 points
give @s minecraft:gold_ingot 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
