execute unless score @s sq.ink matches 1 run return 0
scoreboard players set @s sq.ink 2
experience add @s 100 points
scoreboard players add @s sq.coins 5
give @s minecraft:writable_book 1
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
