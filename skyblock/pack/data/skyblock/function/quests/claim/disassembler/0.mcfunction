execute unless score @s sq.disassembler matches 1 run return 0
scoreboard players set @s sq.disassembler 2
experience add @s 150 points
scoreboard players add @s sq.coins 8
give @s minecraft:experience_bottle 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
