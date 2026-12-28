execute unless score @s sq.pot_rank matches 1 run return 0
scoreboard players set @s sq.pot_rank 2
experience add @s 40 points
scoreboard players add @s sq.coins 2
give @s minecraft:gold_ingot 4
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
