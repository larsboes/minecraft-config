execute unless score @s sq.end matches 1.. run return 0
execute unless score @s sq.coins matches 20.. run return 0
scoreboard players remove @s sq.coins 20
give @s minecraft:enderman_spawn_egg 1
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.4
