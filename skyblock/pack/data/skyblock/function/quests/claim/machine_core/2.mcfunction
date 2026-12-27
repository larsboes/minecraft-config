execute unless score @s sq.machine_core matches 1 run return 0
scoreboard players set @s sq.machine_core 2
experience add @s 300 points
scoreboard players add @s sq.coins 15
give @s ae2:cell_component_16k 2
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
