scoreboard players operation #r2 vl = #radius vl
scoreboard players add #r2 vl 32
execute store result storage village_life:arg r2 int 1 run scoreboard players get #r2 vl
scoreboard players operation #step0 vl = #radius vl
execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:village/grow with storage village_life:arg
execute if score #radius vl > #step0 vl run function village_life:village/reach
