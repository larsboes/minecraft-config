execute unless score @s sq.drive matches 1 run return 0
scoreboard players set @s sq.drive 2
experience add @s 90 points
scoreboard players add @s sq.coins 5
give @s ae2:certus_quartz_crystal 32
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
