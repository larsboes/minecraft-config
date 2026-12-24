scoreboard players set #ok vl 0
execute store result storage village_life:arg bx int 1 run scoreboard players get @s vl.bld_x
execute store result storage village_life:arg by int 1 run scoreboard players get @s vl.bld_y
execute store result storage village_life:arg bz int 1 run scoreboard players get @s vl.bld_z
function village_life:build/check with storage village_life:arg
