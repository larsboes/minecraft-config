execute unless score @s sq.certus matches 1 run return 0
scoreboard players set @s sq.certus 2
experience add @s 90 points
give @s minecraft:quartz 16
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
