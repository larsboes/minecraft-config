clear @s #minecraft:beds 2
give @s minecraft:emerald 6
xp add @s 30 points
scoreboard players add #done vl 1
scoreboard players set #req vl 0
scoreboard players operation #reqday vl = #today vl
tellraw @s [{"text":"Delivered ","color":"green"},{"text":"2 Beds","color":"yellow"},{"text":". The village thanks you: 6 emeralds.","color":"green"}]
playsound minecraft:entity.villager.celebrate master @s ~ ~ ~ 1 1
