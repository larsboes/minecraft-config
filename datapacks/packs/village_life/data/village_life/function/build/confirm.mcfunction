function village_life:village/refresh
execute unless score #bld_active vl matches 1.. run return run function village_life:buildings/open
kill @e[type=minecraft:block_display,tag=vl.bld_ghost]
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_stage 0
execute as @e[type=minecraft:marker,tag=vl.here,limit=1] at @s run function village_life:build/place_stage
tellraw @s {"text":"Construction started! Stages advance passively or via Supply materials.","color":"green"}
function village_life:buildings/open
