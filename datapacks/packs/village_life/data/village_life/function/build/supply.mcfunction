function village_life:village/refresh
execute unless score #bld_active vl matches 1.. run return run function village_life:buildings/open
scoreboard players operation #bld_stage vl = @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_stage
execute unless score #bld_stage vl matches 0..3 run return run tellraw @s {"text":"Confirm the building preview first.","color":"gold"}
execute as @e[type=minecraft:marker,tag=vl.here,limit=1] at @s run function village_life:build/validate
execute unless score #ok vl matches 1 run return run tellraw @s {"text":"The plot is blocked. Clear the site or cancel construction.","color":"gold"}
execute if score #bld_active vl matches 1 store result score #have vl run clear @s minecraft:oak_log 0
execute if score #bld_active vl matches 2 store result score #have vl run clear @s minecraft:cobblestone 0
execute if score #bld_active vl matches 3 store result score #have vl run clear @s minecraft:glass 0
execute if score #bld_active vl matches 4 store result score #have vl run clear @s minecraft:iron_ingot 0
execute if score #bld_active vl matches 5 store result score #have vl run clear @s minecraft:stone_bricks 0
execute if score #bld_active vl matches 6 store result score #have vl run clear @s minecraft:iron_ingot 0
execute if score #bld_active vl matches 7 store result score #have vl run clear @s minecraft:quartz 0
execute if score #bld_active vl matches 8 store result score #have vl run clear @s minecraft:prismarine_shard 0
execute if score #bld_active vl matches 1 if score #have vl matches 16.. run clear @s minecraft:oak_log 16
execute if score #bld_active vl matches 1 if score #have vl matches 16.. as @e[type=minecraft:marker,tag=vl.here,limit=1] at @s run function village_life:build/place_stage
execute if score #bld_active vl matches 1 if score #have vl matches ..15 run tellraw @s {"text":"Need 16 Oak Logs to boost Granary.","color":"red"}
execute if score #bld_active vl matches 2 if score #have vl matches 24.. run clear @s minecraft:cobblestone 24
execute if score #bld_active vl matches 2 if score #have vl matches 24.. as @e[type=minecraft:marker,tag=vl.here,limit=1] at @s run function village_life:build/place_stage
execute if score #bld_active vl matches 2 if score #have vl matches ..23 run tellraw @s {"text":"Need 24 Cobblestone to boost Sawmill.","color":"red"}
execute if score #bld_active vl matches 3 if score #have vl matches 16.. run clear @s minecraft:glass 16
execute if score #bld_active vl matches 3 if score #have vl matches 16.. as @e[type=minecraft:marker,tag=vl.here,limit=1] at @s run function village_life:build/place_stage
execute if score #bld_active vl matches 3 if score #have vl matches ..15 run tellraw @s {"text":"Need 16 Glass to boost Greenhouse.","color":"red"}
execute if score #bld_active vl matches 4 if score #have vl matches 12.. run clear @s minecraft:iron_ingot 12
execute if score #bld_active vl matches 4 if score #have vl matches 12.. as @e[type=minecraft:marker,tag=vl.here,limit=1] at @s run function village_life:build/place_stage
execute if score #bld_active vl matches 4 if score #have vl matches ..11 run tellraw @s {"text":"Need 12 Iron Ingots to boost Foundry.","color":"red"}
execute if score #bld_active vl matches 5 if score #have vl matches 24.. run clear @s minecraft:stone_bricks 24
execute if score #bld_active vl matches 5 if score #have vl matches 24.. as @e[type=minecraft:marker,tag=vl.here,limit=1] at @s run function village_life:build/place_stage
execute if score #bld_active vl matches 5 if score #have vl matches ..23 run tellraw @s {"text":"Need 24 Stone Bricks to boost Quarry Yard.","color":"red"}
execute if score #bld_active vl matches 6 if score #have vl matches 16.. run clear @s minecraft:iron_ingot 16
execute if score #bld_active vl matches 6 if score #have vl matches 16.. as @e[type=minecraft:marker,tag=vl.here,limit=1] at @s run function village_life:build/place_stage
execute if score #bld_active vl matches 6 if score #have vl matches ..15 run tellraw @s {"text":"Need 16 Iron Ingots to boost Barracks.","color":"red"}
execute if score #bld_active vl matches 7 if score #have vl matches 16.. run clear @s minecraft:quartz 16
execute if score #bld_active vl matches 7 if score #have vl matches 16.. as @e[type=minecraft:marker,tag=vl.here,limit=1] at @s run function village_life:build/place_stage
execute if score #bld_active vl matches 7 if score #have vl matches ..15 run tellraw @s {"text":"Need 16 Quartz to boost Alchemist Tower.","color":"red"}
execute if score #bld_active vl matches 8 if score #have vl matches 12.. run clear @s minecraft:prismarine_shard 12
execute if score #bld_active vl matches 8 if score #have vl matches 12.. as @e[type=minecraft:marker,tag=vl.here,limit=1] at @s run function village_life:build/place_stage
execute if score #bld_active vl matches 8 if score #have vl matches ..11 run tellraw @s {"text":"Need 12 Prismarine Shards to boost Harbor Shed.","color":"red"}
function village_life:buildings/open
