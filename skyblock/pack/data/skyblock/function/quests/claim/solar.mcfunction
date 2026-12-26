execute unless score @s sq.solar matches 1 run return 0
scoreboard players set @s sq.solar 2
experience add @s 90 points
give @s minecraft:lapis_lazuli 32
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
