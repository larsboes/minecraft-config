execute unless score @s sq.dielectric matches 1 run return 0
scoreboard players set @s sq.dielectric 2
experience add @s 60 points
give @s powah:dielectric_paste 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
