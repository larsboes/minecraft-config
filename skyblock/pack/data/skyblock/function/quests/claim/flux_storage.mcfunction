execute unless score @s sq.flux_storage matches 1 run return 0
scoreboard players set @s sq.flux_storage 2
experience add @s 150 points
scoreboard players add @s sq.coins 8
give @s fluxnetworks:flux_block 2
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
