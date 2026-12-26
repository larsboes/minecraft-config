execute unless score @s sq.silicon matches 1 run return 0
scoreboard players set @s sq.silicon 2
experience add @s 90 points
scoreboard players add @s sq.coins 5
give @s ae2:silicon 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
