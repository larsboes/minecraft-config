execute unless score @s sq.elevator matches 1 run return 0
scoreboard players set @s sq.elevator 2
experience add @s 90 points
scoreboard players add @s sq.coins 5
give @s elevatorid:elevator_white 2
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
