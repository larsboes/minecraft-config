scoreboard players set #left vl 8
scoreboard players operation #left vl < #stock vl
scoreboard players set #need vl 8
scoreboard players operation #need vl -= #left vl
execute store result storage village_life:arg payment.count int 1 run scoreboard players get #need vl
data modify storage village_life:arg payment.item set value "#minecraft:small_flowers"
scoreboard players set #paid vl 0
execute if score #need vl matches 1.. run function village_life:request/clear with storage village_life:arg payment
execute unless score #paid vl = #need vl run return 0
execute if score #left vl matches 1.. if score @s sack.allium matches 1.. run function village_life:request/take {id:"allium"}
execute if score #left vl matches 1.. if score @s sack.azure_bluet matches 1.. run function village_life:request/take {id:"azure_bluet"}
execute if score #left vl matches 1.. if score @s sack.blue_orchid matches 1.. run function village_life:request/take {id:"blue_orchid"}
execute if score #left vl matches 1.. if score @s sack.closed_eyeblossom matches 1.. run function village_life:request/take {id:"closed_eyeblossom"}
execute if score #left vl matches 1.. if score @s sack.cornflower matches 1.. run function village_life:request/take {id:"cornflower"}
execute if score #left vl matches 1.. if score @s sack.dandelion matches 1.. run function village_life:request/take {id:"dandelion"}
execute if score #left vl matches 1.. if score @s sack.golden_dandelion matches 1.. run function village_life:request/take {id:"golden_dandelion"}
execute if score #left vl matches 1.. if score @s sack.lily_of_the_valley matches 1.. run function village_life:request/take {id:"lily_of_the_valley"}
execute if score #left vl matches 1.. if score @s sack.open_eyeblossom matches 1.. run function village_life:request/take {id:"open_eyeblossom"}
execute if score #left vl matches 1.. if score @s sack.orange_tulip matches 1.. run function village_life:request/take {id:"orange_tulip"}
execute if score #left vl matches 1.. if score @s sack.oxeye_daisy matches 1.. run function village_life:request/take {id:"oxeye_daisy"}
execute if score #left vl matches 1.. if score @s sack.pink_tulip matches 1.. run function village_life:request/take {id:"pink_tulip"}
execute if score #left vl matches 1.. if score @s sack.poppy matches 1.. run function village_life:request/take {id:"poppy"}
execute if score #left vl matches 1.. if score @s sack.red_tulip matches 1.. run function village_life:request/take {id:"red_tulip"}
execute if score #left vl matches 1.. if score @s sack.torchflower matches 1.. run function village_life:request/take {id:"torchflower"}
execute if score #left vl matches 1.. if score @s sack.white_tulip matches 1.. run function village_life:request/take {id:"white_tulip"}
execute if score #left vl matches 1.. if score @s sack.wither_rose matches 1.. run function village_life:request/take {id:"wither_rose"}
execute unless score #left vl matches 0 run return 0
give @s minecraft:emerald 4
xp add @s 20 points
scoreboard players add #done vl 1
scoreboard players set #req vl 0
scoreboard players operation #reqday vl = #today vl
tellraw @s [{"text":"Delivered ","color":"green"},{"text":"8 Flowers","color":"yellow"},{"text":". The village thanks you: 4 emeralds.","color":"green"}]
playsound minecraft:entity.villager.celebrate master @s ~ ~ ~ 1 1
