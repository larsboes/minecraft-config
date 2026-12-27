execute unless score @s sq.eye matches 1.. run return 0
execute unless score @s sq.coins matches 12.. run return 0
scoreboard players remove @s sq.coins 12
give @s minecraft:creeper_spawn_egg 1
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.4
