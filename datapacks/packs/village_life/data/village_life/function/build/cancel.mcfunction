function village_life:village/refresh
kill @e[type=minecraft:block_display,tag=vl.bld_ghost]
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_active 0
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_stage 0
tellraw @s {"text":"Construction cancelled.","color":"gray"}
function village_life:buildings/open
