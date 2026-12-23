function village_life:load_state
execute if score #bld_stage vl matches -1 as @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:build/clear_preview
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_active 0
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_stage 0
tellraw @s {"text":"Construction cancelled.","color":"gray"}
function village_life:buildings/open
