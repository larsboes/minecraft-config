execute unless score @s sq.sleep matches 1 run return 0
scoreboard players set @s sq.sleep 2
experience add @s 40 points
scoreboard players add @s sq.coins 2
give @s minecraft:torch 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
