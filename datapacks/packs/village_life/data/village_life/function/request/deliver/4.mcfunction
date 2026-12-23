clear @s minecraft:iron_ingot 8
give @s minecraft:emerald 8
xp add @s 40 points
scoreboard players add #done vl 1
scoreboard players set #req vl 0
scoreboard players operation #reqday vl = #today vl
tellraw @s [{"text":"Delivered ","color":"green"},{"text":"8 Iron Ingots","color":"yellow"},{"text":". The village thanks you: 8 emeralds.","color":"green"}]
playsound minecraft:entity.villager.celebrate master @s ~ ~ ~ 1 1
