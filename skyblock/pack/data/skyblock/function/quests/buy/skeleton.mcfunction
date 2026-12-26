execute unless score @s sq.eye matches 1.. run return 0
execute unless score @s sq.coins matches 10.. run return 0
scoreboard players remove @s sq.coins 10
give @s minecraft:skeleton_spawn_egg 1
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.4
