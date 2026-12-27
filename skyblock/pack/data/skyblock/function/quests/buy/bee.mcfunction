execute unless score @s sq.honey matches 1.. run return 0
execute unless score @s sq.coins matches 6.. run return 0
scoreboard players remove @s sq.coins 6
give @s minecraft:bee_spawn_egg 1
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.4
