execute if score #level vl matches 1 run data modify storage village_life:arg label set value "Hamlet"
execute if score #level vl matches 2 run data modify storage village_life:arg label set value "Village"
execute if score #level vl matches 3 run data modify storage village_life:arg label set value "Town"
execute if score #level vl matches 4 run data modify storage village_life:arg label set value "Market Town"
execute if score #level vl matches 5 run data modify storage village_life:arg label set value "Chartered City"
execute if score #level vl matches 6 run data modify storage village_life:arg label set value "Grand Haven"
execute store result storage village_life:arg villagers int 1 run scoreboard players get #villagers vl
execute store result storage village_life:arg workers int 1 run scoreboard players get #workers vl
execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:sign/set with storage village_life:arg
