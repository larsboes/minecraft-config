execute unless score @s sq.enchant matches 1 run return 0
scoreboard players set @s sq.enchant 2
experience add @s 150 points
give @s minecraft:lapis_lazuli 32
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
