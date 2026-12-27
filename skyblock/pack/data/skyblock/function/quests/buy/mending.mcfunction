execute unless score @s sq.enchant matches 1.. run return 0
execute unless score @s sq.coins matches 15.. run return 0
scoreboard players remove @s sq.coins 15
give @s minecraft:enchanted_book[stored_enchantments={"minecraft:mending":1}] 1
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.4
