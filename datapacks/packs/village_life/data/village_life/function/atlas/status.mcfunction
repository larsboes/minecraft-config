function village_life:find
tag @e[type=minecraft:marker,tag=vl.mine] remove vl.mine
scoreboard players operation #pid vl = @s vl.pid
execute as @e[type=minecraft:marker,tag=vl.proposal] if score @s vl.pid = #pid vl run tag @s add vl.mine
data modify storage village_life:atlas now set value {}
execute store result storage village_life:atlas now.name int 1 run scoreboard players get @e[type=minecraft:marker,tag=vl.here,limit=1] vl.name
execute store result storage village_life:atlas now.level int 1 run scoreboard players get @e[type=minecraft:marker,tag=vl.here,limit=1] vl.level
execute store result storage village_life:atlas now.radius int 1 run scoreboard players get @e[type=minecraft:marker,tag=vl.here,limit=1] vl.radius
execute store result storage village_life:atlas now.req int 1 run scoreboard players get @e[type=minecraft:marker,tag=vl.here,limit=1] vl.req
execute store result storage village_life:atlas now.bld_active int 1 run scoreboard players get @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_active
execute store result storage village_life:atlas now.bld_stage int 1 run scoreboard players get @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_stage
execute store result storage village_life:atlas now.bld_x int 1 run scoreboard players get @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_x
execute store result storage village_life:atlas now.bld_y int 1 run scoreboard players get @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_y
execute store result storage village_life:atlas now.bld_z int 1 run scoreboard players get @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_z
execute store result storage village_life:atlas now.offer int 1 run scoreboard players get @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.kind
execute store result storage village_life:atlas now.x int 1 run data get entity @e[type=minecraft:marker,tag=vl.here,limit=1] Pos[0]
execute store result storage village_life:atlas now.px int 1 run data get entity @e[type=minecraft:marker,tag=vl.mine,limit=1] Pos[0]
execute store result storage village_life:atlas now.y int 1 run data get entity @e[type=minecraft:marker,tag=vl.here,limit=1] Pos[1]
execute store result storage village_life:atlas now.py int 1 run data get entity @e[type=minecraft:marker,tag=vl.mine,limit=1] Pos[1]
execute store result storage village_life:atlas now.z int 1 run data get entity @e[type=minecraft:marker,tag=vl.here,limit=1] Pos[2]
execute store result storage village_life:atlas now.pz int 1 run data get entity @e[type=minecraft:marker,tag=vl.mine,limit=1] Pos[2]
execute store success score #changed vl run data modify storage village_life:atlas last set from storage village_life:atlas now
execute if score #changed vl matches 1 run function village_life:atlas/report with storage village_life:atlas now
