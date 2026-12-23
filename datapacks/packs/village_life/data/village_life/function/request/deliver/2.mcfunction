clear @s minecraft:torch 32
give @s minecraft:emerald 4
xp add @s 20 points
scoreboard players add #done vl 1
scoreboard players set #req vl 0
scoreboard players operation #reqday vl = #today vl
tellraw @s [{"text":"Delivered ","color":"green"},{"text":"32 Torches","color":"yellow"},{"text":". The village thanks you: 4 emeralds.","color":"green"}]
playsound minecraft:entity.villager.celebrate master @s ~ ~ ~ 1 1
