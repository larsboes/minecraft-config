execute unless score @s sq.bread matches 1.. run return 0
execute unless score @s sq.coins matches 2.. run return 0
scoreboard players remove @s sq.coins 2
give @s minecraft:cooked_beef 16
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.4
