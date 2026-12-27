execute unless score @s sq.diamond_stick matches 1 run return 0
scoreboard players set @s sq.diamond_stick 2
experience add @s 90 points
scoreboard players add @s sq.coins 5
give @s minecraft:quartz_block 32
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
