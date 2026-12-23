scoreboard players set #left vl 2
scoreboard players operation #left vl < #stock vl
scoreboard players set #need vl 2
scoreboard players operation #need vl -= #left vl
execute store result storage village_life:arg payment.count int 1 run scoreboard players get #need vl
data modify storage village_life:arg payment.item set value "#minecraft:beds"
scoreboard players set #paid vl 0
execute if score #need vl matches 1.. run function village_life:request/clear with storage village_life:arg payment
execute unless score #paid vl = #need vl run return 0
execute if score #left vl matches 1.. if score @s sack.black_bed matches 1.. run function village_life:request/take {id:"black_bed"}
execute if score #left vl matches 1.. if score @s sack.blue_bed matches 1.. run function village_life:request/take {id:"blue_bed"}
execute if score #left vl matches 1.. if score @s sack.brown_bed matches 1.. run function village_life:request/take {id:"brown_bed"}
execute if score #left vl matches 1.. if score @s sack.cyan_bed matches 1.. run function village_life:request/take {id:"cyan_bed"}
execute if score #left vl matches 1.. if score @s sack.gray_bed matches 1.. run function village_life:request/take {id:"gray_bed"}
execute if score #left vl matches 1.. if score @s sack.green_bed matches 1.. run function village_life:request/take {id:"green_bed"}
execute if score #left vl matches 1.. if score @s sack.light_blue_bed matches 1.. run function village_life:request/take {id:"light_blue_bed"}
execute if score #left vl matches 1.. if score @s sack.light_gray_bed matches 1.. run function village_life:request/take {id:"light_gray_bed"}
execute if score #left vl matches 1.. if score @s sack.lime_bed matches 1.. run function village_life:request/take {id:"lime_bed"}
execute if score #left vl matches 1.. if score @s sack.magenta_bed matches 1.. run function village_life:request/take {id:"magenta_bed"}
execute if score #left vl matches 1.. if score @s sack.orange_bed matches 1.. run function village_life:request/take {id:"orange_bed"}
execute if score #left vl matches 1.. if score @s sack.pink_bed matches 1.. run function village_life:request/take {id:"pink_bed"}
execute if score #left vl matches 1.. if score @s sack.purple_bed matches 1.. run function village_life:request/take {id:"purple_bed"}
execute if score #left vl matches 1.. if score @s sack.red_bed matches 1.. run function village_life:request/take {id:"red_bed"}
execute if score #left vl matches 1.. if score @s sack.white_bed matches 1.. run function village_life:request/take {id:"white_bed"}
execute if score #left vl matches 1.. if score @s sack.yellow_bed matches 1.. run function village_life:request/take {id:"yellow_bed"}
execute unless score #left vl matches 0 run return 0
give @s minecraft:emerald 6
xp add @s 30 points
scoreboard players add #done vl 1
scoreboard players set #req vl 0
scoreboard players operation #reqday vl = #today vl
tellraw @s [{"text":"Delivered ","color":"green"},{"text":"2 Beds","color":"yellow"},{"text":". The village thanks you: 6 emeralds.","color":"green"}]
playsound minecraft:entity.villager.celebrate master @s ~ ~ ~ 1 1
