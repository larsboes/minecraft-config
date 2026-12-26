execute unless score @s sq.echo matches 1 run return 0
scoreboard players set @s sq.echo 2
experience add @s 100 points
scoreboard players add @s sq.coins 5
give @s minecraft:sculk 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
