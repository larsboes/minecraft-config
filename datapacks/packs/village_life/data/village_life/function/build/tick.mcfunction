scoreboard players operation #gap vl = #today vl
scoreboard players operation #gap vl -= @s vl.bld_day
execute if score @s vl.bld_active matches 1 if score #gap vl matches 2.. run function village_life:build/place_stage
execute if score @s vl.bld_active matches 2 if score #gap vl matches 2.. run function village_life:build/place_stage
execute if score @s vl.bld_active matches 3 if score #gap vl matches 2.. run function village_life:build/place_stage
execute if score @s vl.bld_active matches 4 if score #gap vl matches 3.. run function village_life:build/place_stage
execute if score @s vl.bld_active matches 5 if score #gap vl matches 3.. run function village_life:build/place_stage
execute if score @s vl.bld_active matches 6 if score #gap vl matches 3.. run function village_life:build/place_stage
execute if score @s vl.bld_active matches 7 if score #gap vl matches 4.. run function village_life:build/place_stage
execute if score @s vl.bld_active matches 8 if score #gap vl matches 4.. run function village_life:build/place_stage
