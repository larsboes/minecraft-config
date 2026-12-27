execute unless score @s sq.crown matches 1 run return 0
scoreboard players set @s sq.crown 2
experience add @s 1000 points
scoreboard players add @s sq.coins 50
give @s minecraft:enchanted_golden_apple 8
give @s minecraft:firework_rocket 64
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
