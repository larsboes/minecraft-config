execute unless score @s sq.spawner matches 1 run return 0
scoreboard players set @s sq.spawner 2
experience add @s 200 points
scoreboard players add @s sq.coins 10
give @s minecraft:slime_spawn_egg 1
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.2
