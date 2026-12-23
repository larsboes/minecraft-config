clear @s minecraft:clay_ball 24
give @s minecraft:emerald 6
xp add @s 30 points
scoreboard players add #done vl 1
scoreboard players set #req vl 0
scoreboard players operation #reqday vl = #today vl
tellraw @s [{"text":"Delivered ","color":"green"},{"text":"24 Clay Balls","color":"yellow"},{"text":". The village thanks you: 6 emeralds.","color":"green"}]
playsound minecraft:entity.villager.celebrate master @s ~ ~ ~ 1 1
