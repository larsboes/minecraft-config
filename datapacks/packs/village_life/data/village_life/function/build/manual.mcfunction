$execute positioned $(x) ~ $(z) if loaded ~ ~ ~ positioned over motion_blocking_no_leaves align xyz positioned ~0.5 ~ ~0.5 run function village_life:build/eval
execute if score #hits vl matches 1.. at @e[type=minecraft:marker,tag=vl.plot,limit=1] run function village_life:build/reserve
kill @e[type=minecraft:marker,tag=vl.plot,limit=1]
