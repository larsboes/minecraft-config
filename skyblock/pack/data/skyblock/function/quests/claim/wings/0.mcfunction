execute unless score @s sq.wings matches 1 run return 0
scoreboard players set @s sq.wings 2
experience add @s 120 points
scoreboard players add @s sq.coins 6
give @s minecraft:firework_rocket 64
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
