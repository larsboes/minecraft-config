execute unless score @s sq.diamond matches 1 run return 0
scoreboard players set @s sq.diamond 2
experience add @s 100 points
give @s minecraft:lapis_block 4
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
