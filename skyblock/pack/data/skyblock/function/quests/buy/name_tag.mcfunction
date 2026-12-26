execute unless score @s sq.leather matches 1.. run return 0
execute unless score @s sq.coins matches 4.. run return 0
scoreboard players remove @s sq.coins 4
give @s minecraft:name_tag 1
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.4
