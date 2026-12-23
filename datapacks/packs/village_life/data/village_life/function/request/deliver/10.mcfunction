clear @s minecraft:glass_pane 16
give @s minecraft:emerald 5
xp add @s 25 points
scoreboard players add #done vl 1
scoreboard players set #req vl 0
scoreboard players operation #reqday vl = #today vl
tellraw @s [{"text":"Delivered ","color":"green"},{"text":"16 Glass Panes","color":"yellow"},{"text":". The village thanks you: 5 emeralds.","color":"green"}]
playsound minecraft:entity.villager.celebrate master @s ~ ~ ~ 1 1
