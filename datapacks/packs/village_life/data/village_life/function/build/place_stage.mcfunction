scoreboard players operation #bld_id vl = @s vl.bld_active
scoreboard players operation #bs vl = @s vl.bld_stage
scoreboard players operation #st vl = @s vl.style
execute if score #st vl matches ..0 run scoreboard players set #st vl 1
scoreboard players remove #st vl 1
execute store result storage village_life:arg bx int 1 run scoreboard players get @s vl.bld_x
execute store result storage village_life:arg by int 1 run scoreboard players get @s vl.bld_y
execute store result storage village_life:arg bz int 1 run scoreboard players get @s vl.bld_z
function village_life:build/dispatch with storage village_life:arg
