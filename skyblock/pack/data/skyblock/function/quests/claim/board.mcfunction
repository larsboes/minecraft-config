execute unless score @s sq.board matches 1 run return 0
scoreboard players set @s sq.board 2
experience add @s 30 points
scoreboard players add @s sq.coins 2
give @s minecraft:beef 4
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
