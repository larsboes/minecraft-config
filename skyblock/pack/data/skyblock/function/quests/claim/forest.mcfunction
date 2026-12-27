execute unless score @s sq.forest matches 1 run return 0
scoreboard players set @s sq.forest 2
experience add @s 1000 points
scoreboard players add @s sq.coins 50
give @s minecraft:enchanted_golden_apple 4
give @s minecraft:netherite_ingot 4
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
