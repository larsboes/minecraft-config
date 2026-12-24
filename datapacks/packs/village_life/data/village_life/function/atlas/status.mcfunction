function village_life:find
tag @e[type=minecraft:marker,tag=vl.mine] remove vl.mine
scoreboard players operation #pid vl = @s vl.pid
execute as @e[type=minecraft:marker,tag=vl.proposal] if score @s vl.pid = #pid vl run tag @s add vl.mine
data modify storage village_life:atlas now set value {"villagers":0,"workers":0,"days":0,"spec":0,"bld_mask":0,"refresh":0,"n0":0,"l0":0,"f0":0,"r0":0,"n1":0,"l1":0,"f1":0,"r1":0,"n2":0,"l2":0,"f2":0,"r2":0,"n3":0,"l3":0,"f3":0,"r3":0,"n4":0,"l4":0,"f4":0,"r4":0,"n5":0,"l5":0,"f5":0,"r5":0,"n6":0,"l6":0,"f6":0,"r6":0,"n7":0,"l7":0,"f7":0,"r7":0,"n8":0,"l8":0,"f8":0,"r8":0,"n9":0,"l9":0,"f9":0,"r9":0,"n10":0,"l10":0,"f10":0,"r10":0,"n11":0,"l11":0,"f11":0,"r11":0,"n12":0,"l12":0,"f12":0,"r12":0,"t0":0,"t1":0,"t2":0,"t3":0,"t4":0,"t5":0,"t6":0,"t7":0,"t8":0,"t9":0,"t10":0,"t11":0,"table":622154621}
execute store result storage village_life:atlas now.footx int 1 run data get entity @s Pos[0] 100
execute store result storage village_life:atlas now.footy int 1 run data get entity @s Pos[1] 100
execute store result storage village_life:atlas now.footz int 1 run data get entity @s Pos[2] 100
execute if entity @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:atlas/economy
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
