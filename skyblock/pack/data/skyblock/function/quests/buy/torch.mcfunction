execute unless score @s sq.furnace matches 1.. run return 0
execute unless score @s sq.coins matches 1.. run return 0
scoreboard players remove @s sq.coins 1
give @s minecraft:torch 32
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.4
