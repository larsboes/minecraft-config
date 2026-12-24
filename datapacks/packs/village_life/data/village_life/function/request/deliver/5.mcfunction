scoreboard players set #left vl 32
scoreboard players operation #left vl < #stock vl
scoreboard players set #need vl 32
scoreboard players operation #need vl -= #left vl
execute store result storage village_life:arg payment.count int 1 run scoreboard players get #need vl
data modify storage village_life:arg payment.item set value "#minecraft:logs"
scoreboard players set #paid vl 0
execute if score #need vl matches 1.. run function village_life:request/clear with storage village_life:arg payment
execute unless score #paid vl = #need vl run return 0
execute if score #left vl matches 1.. if score @s sack.acacia_log matches 1.. run function village_life:request/take {id:"acacia_log"}
execute if score #left vl matches 1.. if score @s sack.acacia_wood matches 1.. run function village_life:request/take {id:"acacia_wood"}
execute if score #left vl matches 1.. if score @s sack.birch_log matches 1.. run function village_life:request/take {id:"birch_log"}
execute if score #left vl matches 1.. if score @s sack.birch_wood matches 1.. run function village_life:request/take {id:"birch_wood"}
execute if score #left vl matches 1.. if score @s sack.cherry_log matches 1.. run function village_life:request/take {id:"cherry_log"}
execute if score #left vl matches 1.. if score @s sack.cherry_wood matches 1.. run function village_life:request/take {id:"cherry_wood"}
execute if score #left vl matches 1.. if score @s sack.crimson_hyphae matches 1.. run function village_life:request/take {id:"crimson_hyphae"}
execute if score #left vl matches 1.. if score @s sack.crimson_stem matches 1.. run function village_life:request/take {id:"crimson_stem"}
execute if score #left vl matches 1.. if score @s sack.dark_oak_log matches 1.. run function village_life:request/take {id:"dark_oak_log"}
execute if score #left vl matches 1.. if score @s sack.dark_oak_wood matches 1.. run function village_life:request/take {id:"dark_oak_wood"}
execute if score #left vl matches 1.. if score @s sack.jungle_log matches 1.. run function village_life:request/take {id:"jungle_log"}
execute if score #left vl matches 1.. if score @s sack.jungle_wood matches 1.. run function village_life:request/take {id:"jungle_wood"}
execute if score #left vl matches 1.. if score @s sack.mangrove_log matches 1.. run function village_life:request/take {id:"mangrove_log"}
execute if score #left vl matches 1.. if score @s sack.mangrove_wood matches 1.. run function village_life:request/take {id:"mangrove_wood"}
execute if score #left vl matches 1.. if score @s sack.oak_log matches 1.. run function village_life:request/take {id:"oak_log"}
execute if score #left vl matches 1.. if score @s sack.oak_wood matches 1.. run function village_life:request/take {id:"oak_wood"}
execute if score #left vl matches 1.. if score @s sack.pale_oak_log matches 1.. run function village_life:request/take {id:"pale_oak_log"}
execute if score #left vl matches 1.. if score @s sack.pale_oak_wood matches 1.. run function village_life:request/take {id:"pale_oak_wood"}
execute if score #left vl matches 1.. if score @s sack.poplar_log matches 1.. run function village_life:request/take {id:"poplar_log"}
execute if score #left vl matches 1.. if score @s sack.poplar_wood matches 1.. run function village_life:request/take {id:"poplar_wood"}
execute if score #left vl matches 1.. if score @s sack.spruce_log matches 1.. run function village_life:request/take {id:"spruce_log"}
execute if score #left vl matches 1.. if score @s sack.spruce_wood matches 1.. run function village_life:request/take {id:"spruce_wood"}
execute if score #left vl matches 1.. if score @s sack.stripped_acacia_log matches 1.. run function village_life:request/take {id:"stripped_acacia_log"}
execute if score #left vl matches 1.. if score @s sack.stripped_acacia_wood matches 1.. run function village_life:request/take {id:"stripped_acacia_wood"}
execute if score #left vl matches 1.. if score @s sack.stripped_birch_log matches 1.. run function village_life:request/take {id:"stripped_birch_log"}
execute if score #left vl matches 1.. if score @s sack.stripped_birch_wood matches 1.. run function village_life:request/take {id:"stripped_birch_wood"}
execute if score #left vl matches 1.. if score @s sack.stripped_cherry_log matches 1.. run function village_life:request/take {id:"stripped_cherry_log"}
execute if score #left vl matches 1.. if score @s sack.stripped_cherry_wood matches 1.. run function village_life:request/take {id:"stripped_cherry_wood"}
execute if score #left vl matches 1.. if score @s sack.stripped_crimson_hyphae matches 1.. run function village_life:request/take {id:"stripped_crimson_hyphae"}
execute if score #left vl matches 1.. if score @s sack.stripped_crimson_stem matches 1.. run function village_life:request/take {id:"stripped_crimson_stem"}
execute if score #left vl matches 1.. if score @s sack.stripped_dark_oak_log matches 1.. run function village_life:request/take {id:"stripped_dark_oak_log"}
execute if score #left vl matches 1.. if score @s sack.stripped_dark_oak_wood matches 1.. run function village_life:request/take {id:"stripped_dark_oak_wood"}
execute if score #left vl matches 1.. if score @s sack.stripped_jungle_log matches 1.. run function village_life:request/take {id:"stripped_jungle_log"}
execute if score #left vl matches 1.. if score @s sack.stripped_jungle_wood matches 1.. run function village_life:request/take {id:"stripped_jungle_wood"}
execute if score #left vl matches 1.. if score @s sack.stripped_mangrove_log matches 1.. run function village_life:request/take {id:"stripped_mangrove_log"}
execute if score #left vl matches 1.. if score @s sack.stripped_mangrove_wood matches 1.. run function village_life:request/take {id:"stripped_mangrove_wood"}
execute if score #left vl matches 1.. if score @s sack.stripped_oak_log matches 1.. run function village_life:request/take {id:"stripped_oak_log"}
execute if score #left vl matches 1.. if score @s sack.stripped_oak_wood matches 1.. run function village_life:request/take {id:"stripped_oak_wood"}
execute if score #left vl matches 1.. if score @s sack.stripped_pale_oak_log matches 1.. run function village_life:request/take {id:"stripped_pale_oak_log"}
execute if score #left vl matches 1.. if score @s sack.stripped_pale_oak_wood matches 1.. run function village_life:request/take {id:"stripped_pale_oak_wood"}
execute if score #left vl matches 1.. if score @s sack.stripped_poplar_log matches 1.. run function village_life:request/take {id:"stripped_poplar_log"}
execute if score #left vl matches 1.. if score @s sack.stripped_poplar_wood matches 1.. run function village_life:request/take {id:"stripped_poplar_wood"}
execute if score #left vl matches 1.. if score @s sack.stripped_spruce_log matches 1.. run function village_life:request/take {id:"stripped_spruce_log"}
execute if score #left vl matches 1.. if score @s sack.stripped_spruce_wood matches 1.. run function village_life:request/take {id:"stripped_spruce_wood"}
execute if score #left vl matches 1.. if score @s sack.stripped_warped_hyphae matches 1.. run function village_life:request/take {id:"stripped_warped_hyphae"}
execute if score #left vl matches 1.. if score @s sack.stripped_warped_stem matches 1.. run function village_life:request/take {id:"stripped_warped_stem"}
execute if score #left vl matches 1.. if score @s sack.warped_hyphae matches 1.. run function village_life:request/take {id:"warped_hyphae"}
execute if score #left vl matches 1.. if score @s sack.warped_stem matches 1.. run function village_life:request/take {id:"warped_stem"}
execute unless score #left vl matches 0 run return 0
give @s minecraft:emerald 6
xp add @s 30 points
scoreboard players add #done vl 1
scoreboard players set #req vl 0
scoreboard players operation #reqday vl = #today vl
tellraw @s [{"text":"Delivered ","color":"green"},{"text":"32 Logs","color":"yellow"},{"text":". The village thanks you: 6 emeralds.","color":"green"}]
playsound minecraft:entity.villager.celebrate master @s ~ ~ ~ 1 1
