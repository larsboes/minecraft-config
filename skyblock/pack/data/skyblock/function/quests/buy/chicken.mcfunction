execute unless score @s sq.island matches 1.. run return 0
execute unless score @s sq.coins matches 5.. run return 0
scoreboard players remove @s sq.coins 5
give @s minecraft:chicken_spawn_egg 1
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.4
