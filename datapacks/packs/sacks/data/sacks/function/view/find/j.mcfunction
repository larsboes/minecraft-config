# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: J","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.jack_o_lantern matches 1.. run function sacks:ui/row {i:802}
execute if score @s sack.jack_o_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jukebox matches 1.. run function sacks:ui/row {i:803}
execute if score @s sack.jukebox matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_boat matches 1.. run function sacks:ui/row {i:180}
execute if score @s sack.jungle_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_chest_boat matches 1.. run function sacks:ui/row {i:299}
execute if score @s sack.jungle_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_button matches 1.. run function sacks:ui/row {i:238}
execute if score @s sack.jungle_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_door matches 1.. run function sacks:ui/row {i:553}
execute if score @s sack.jungle_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_fence matches 1.. run function sacks:ui/row {i:624}
execute if score @s sack.jungle_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_fence_gate matches 1.. run function sacks:ui/row {i:636}
execute if score @s sack.jungle_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_hanging_sign matches 1.. run function sacks:ui/row {i:728}
execute if score @s sack.jungle_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_leaves matches 1.. run function sacks:ui/row {i:822}
execute if score @s sack.jungle_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_log matches 1.. run function sacks:ui/row {i:47}
execute if score @s sack.jungle_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_planks matches 1.. run function sacks:ui/row {i:990}
execute if score @s sack.jungle_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_pressure_plate matches 1.. run function sacks:ui/row {i:1079}
execute if score @s sack.jungle_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_pyramid_map matches 1.. run function sacks:ui/row {i:1103}
execute if score @s sack.jungle_pyramid_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_sapling matches 1.. run function sacks:ui/row {i:59}
execute if score @s sack.jungle_sapling matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_shelf matches 1.. run function sacks:ui/row {i:1168}
execute if score @s sack.jungle_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_sign matches 1.. run function sacks:ui/row {i:1188}
execute if score @s sack.jungle_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_slab matches 1.. run function sacks:ui/row {i:1204}
execute if score @s sack.jungle_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_stairs matches 1.. run function sacks:ui/row {i:1283}
execute if score @s sack.jungle_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_trapdoor matches 1.. run function sacks:ui/row {i:1360}
execute if score @s sack.jungle_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_wood matches 1.. run function sacks:ui/row {i:1485}
execute if score @s sack.jungle_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_jungle_log matches 1.. run function sacks:ui/row {i:840}
execute if score @s sack.stripped_jungle_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_jungle_wood matches 1.. run function sacks:ui/row {i:1494}
execute if score @s sack.stripped_jungle_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with J.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
