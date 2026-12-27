execute unless score @s sq.iron matches 1.. run return 0
execute unless score @s sq.coins matches 3.. run return 0
scoreboard players remove @s sq.coins 3
give @s minecraft:iron_ingot 16
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.4
