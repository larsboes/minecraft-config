execute store result storage village_life:arg x int 1 run data get entity @e[tag=vl.meet,limit=1] Brain.memories."minecraft:meeting_point".value.pos[0]
execute store result storage village_life:arg y int 1 run data get entity @e[tag=vl.meet,limit=1] Brain.memories."minecraft:meeting_point".value.pos[1]
execute store result storage village_life:arg z int 1 run data get entity @e[tag=vl.meet,limit=1] Brain.memories."minecraft:meeting_point".value.pos[2]
function village_life:plan/meeting_bell with storage village_life:arg
