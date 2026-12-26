execute unless score @s sq.auto_hammer matches 1 run return 0
scoreboard players set @s sq.auto_hammer 2
experience add @s 60 points
give @s minecraft:cobblestone 64
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
