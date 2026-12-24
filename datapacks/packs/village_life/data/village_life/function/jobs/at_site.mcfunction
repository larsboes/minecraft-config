$execute if dimension $(dimension) positioned $(x) $(y) $(z) align xyz if entity @e[type=minecraft:marker,tag=vl.j_owner,distance=..$(r),limit=1] run function village_life:jobs/$(action)
