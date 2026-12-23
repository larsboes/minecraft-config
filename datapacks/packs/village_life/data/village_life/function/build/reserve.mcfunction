execute if score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_stage matches -1 as @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:build/clear_preview
execute store result score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_x run data get entity @e[type=minecraft:marker,tag=vl.plot,limit=1] Pos[0]
execute store result score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_y run data get entity @e[type=minecraft:marker,tag=vl.plot,limit=1] Pos[1]
execute store result score @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_z run data get entity @e[type=minecraft:marker,tag=vl.plot,limit=1] Pos[2]
scoreboard players operation @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_active = #bld_pick vl
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_stage -1
summon minecraft:block_display ~ ~ ~ {Tags:["vl.bld_ghost"],Glowing:1b,block_state:{id:"minecraft:light_blue_stained_glass"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-2.5f,0f,-2.5f],scale:[5f,5f,5f]}}
tellraw @s [{"text":"Proposed plot: ","color":"aqua"},{"score":{"name":"@e[type=minecraft:marker,tag=vl.here,limit=1]","objective":"vl.bld_x"}}," ",{"score":{"name":"@e[type=minecraft:marker,tag=vl.here,limit=1]","objective":"vl.bld_y"}}," ",{"score":{"name":"@e[type=minecraft:marker,tag=vl.here,limit=1]","objective":"vl.bld_z"}}," "]
