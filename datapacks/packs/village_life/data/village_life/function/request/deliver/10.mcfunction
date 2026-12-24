scoreboard players set #left vl 16
scoreboard players operation #left vl < #stock vl
scoreboard players set #need vl 16
scoreboard players operation #need vl -= #left vl
execute store result storage village_life:arg payment.count int 1 run scoreboard players get #need vl
data modify storage village_life:arg payment.item set value "minecraft:glass_pane"
scoreboard players set #paid vl 0
execute if score #need vl matches 1.. run function village_life:request/clear with storage village_life:arg payment
execute unless score #paid vl = #need vl run return 0
execute if score #left vl matches 1.. if score @s sack.glass_pane matches 1.. run function village_life:request/take {id:"glass_pane"}
execute unless score #left vl matches 0 run return 0
give @s minecraft:emerald 5
xp add @s 25 points
scoreboard players add #done vl 1
scoreboard players set #req vl 0
scoreboard players operation #reqday vl = #today vl
tellraw @s [{"text":"Delivered ","color":"green"},{"text":"16 Glass Panes","color":"yellow"},{"text":". The village thanks you: 5 emeralds.","color":"green"}]
playsound minecraft:entity.villager.celebrate master @s ~ ~ ~ 1 1
