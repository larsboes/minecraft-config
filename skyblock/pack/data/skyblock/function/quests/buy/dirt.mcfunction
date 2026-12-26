execute unless score @s sq.dirt matches 1.. run return 0
execute unless score @s sq.coins matches 1.. run return 0
scoreboard players remove @s sq.coins 1
give @s minecraft:dirt 32
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.4
