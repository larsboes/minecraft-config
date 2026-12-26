execute unless score @s sq.heart matches 1 run return 0
scoreboard players set @s sq.heart 2
experience add @s 300 points
scoreboard players add @s sq.coins 15
give @s minecraft:enchanted_golden_apple 4
give @s minecraft:firework_rocket 64
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
