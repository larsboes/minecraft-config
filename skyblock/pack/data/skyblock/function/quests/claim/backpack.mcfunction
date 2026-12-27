execute unless score @s sq.backpack matches 1 run return 0
scoreboard players set @s sq.backpack 2
experience add @s 20 points
scoreboard players add @s sq.coins 1
give @s minecraft:cooked_beef 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
