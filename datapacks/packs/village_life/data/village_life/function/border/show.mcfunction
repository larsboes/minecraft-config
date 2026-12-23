scoreboard players set @s vl.border 15
kill @e[type=minecraft:block_display,tag=vl.pillar]
execute store result storage village_life:arg r int 1 run scoreboard players get @e[type=minecraft:marker,tag=vl.here,limit=1] vl.radius
execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:border/ring with storage village_life:arg
function village_life:border/tell with storage village_life:arg
