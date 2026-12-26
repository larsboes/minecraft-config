execute unless score @s sq.feast matches 1 run return 0
scoreboard players set @s sq.feast 2
experience add @s 90 points
give @s minecraft:golden_apple 2
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
