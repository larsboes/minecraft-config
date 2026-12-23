function village_life:village/refresh
execute if score #level vl matches ..2 run return run tellraw @s {"text":"Foundry unlocks at village level 3.","color":"red"}
execute if score #bld_active vl matches 1.. run return run tellraw @s {"text":"A building is already under construction. Supply it or cancel first.","color":"gold"}
kill @e[type=minecraft:block_display,tag=vl.bld_ghost]
execute store result score #bx vl run data get entity @s Pos[0]
execute store result score #by vl run data get entity @s Pos[1]
execute store result score #bz vl run data get entity @s Pos[2]
scoreboard players set #bld_pick vl 4
scoreboard players operation @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_x = #bx vl
scoreboard players operation @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_y = #by vl
scoreboard players operation @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_z = #bz vl
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_active 4
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.bld_stage -1
execute at @s align xyz run summon minecraft:block_display ~-2 ~ ~-2 {Tags:["vl.bld_ghost"],Glowing:1b,block_state:{id:"minecraft:light_blue_stained_glass"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[5f,4f,5f]}}
data modify storage village_life:view d set value {"type":"minecraft:multi_action","title":{"text":"Preview: Foundry","color":"aqua","bold":true},"columns":1,"can_close_with_escape":true,"pause":false,"body":[{"type":"minecraft:plain_message","contents":[{"object":"atlas","sprite":"block/blast_furnace_side"},{"text":" Smithy with blast furnace, smithing table and anvil.\n","color":"white"},{"text":"Builds passively (1 stage every 3 days) or supply 12 Iron Ingots per stage.","color":"gray"}],"width":300}],"actions":[{"label":{"text":"Confirm build here","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 12"},"tooltip":{"text":"Starts stage 1 (foundation) right here.","color":"gray"}},{"label":{"text":"Cancel","color":"red"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 13"}}]}
function village_life:ui/show with storage village_life:view
