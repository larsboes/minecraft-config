clear @s minecraft:cooked_cod 8
give @s minecraft:emerald 4
xp add @s 20 points
scoreboard players add #done vl 1
scoreboard players set #req vl 0
scoreboard players operation #reqday vl = #today vl
tellraw @s [{"text":"Delivered ","color":"green"},{"text":"8 Cooked Cod","color":"yellow"},{"text":". The village thanks you: 4 emeralds.","color":"green"}]
playsound minecraft:entity.villager.celebrate master @s ~ ~ ~ 1 1
