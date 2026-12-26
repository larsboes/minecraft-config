execute unless score @s sq.buses matches 1 run return 0
scoreboard players set @s sq.buses 2
experience add @s 90 points
give @s minecraft:hopper 4
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
