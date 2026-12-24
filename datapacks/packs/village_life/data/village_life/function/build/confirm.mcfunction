function village_life:village/refresh
execute unless score #bld_active vl matches 1.. run return run function village_life:buildings/open
execute unless score #bld_stage vl matches -1 run return 0
execute as @e[type=minecraft:marker,tag=vl.here,limit=1] at @s run function village_life:build/validate
execute unless score #ok vl matches 1 run return run tellraw @s {"text":"The plot is blocked. Clear the site or cancel construction.","color":"gold"}
execute as @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:build/clear_preview
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_stage 0
execute as @e[type=minecraft:marker,tag=vl.here,limit=1] at @s run function village_life:build/place_stage
tellraw @s {"text":"Construction started! Stages advance passively or via Supply materials.","color":"green"}
function village_life:buildings/open
