execute unless score @s sq.hardened matches 1 run return 0
scoreboard players set @s sq.hardened 2
experience add @s 90 points
give @s powah:steel_energized 8
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
