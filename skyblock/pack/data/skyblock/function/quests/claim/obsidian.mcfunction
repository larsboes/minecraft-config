execute unless score @s sq.obsidian matches 1 run return 0
scoreboard players set @s sq.obsidian 2
experience add @s 40 points
scoreboard players add @s sq.coins 2
give @s minecraft:flint_and_steel 1
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
