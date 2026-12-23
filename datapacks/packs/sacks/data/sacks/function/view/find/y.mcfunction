# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: Y","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.yellow_banner matches 1.. run function sacks:ui/row {i:144}
execute if score @s sack.yellow_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_bed matches 1.. run function sacks:ui/row {i:162}
execute if score @s sack.yellow_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_bundle matches 1.. run function sacks:ui/row {i:225}
execute if score @s sack.yellow_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_candle matches 1.. run function sacks:ui/row {i:268}
execute if score @s sack.yellow_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_carpet matches 1.. run function sacks:ui/row {i:284}
execute if score @s sack.yellow_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_concrete matches 1.. run function sacks:ui/row {i:367}
execute if score @s sack.yellow_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_concrete_powder matches 1.. run function sacks:ui/row {i:383}
execute if score @s sack.yellow_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_concrete_slab matches 1.. run function sacks:ui/row {i:399}
execute if score @s sack.yellow_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_concrete_stairs matches 1.. run function sacks:ui/row {i:415}
execute if score @s sack.yellow_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_cushion matches 1.. run function sacks:ui/row {i:477}
execute if score @s sack.yellow_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_dye matches 1.. run function sacks:ui/row {i:582}
execute if score @s sack.yellow_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_glazed_terracotta matches 1.. run function sacks:ui/row {i:688}
execute if score @s sack.yellow_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_harness matches 1.. run function sacks:ui/row {i:749}
execute if score @s sack.yellow_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_poplar_leaves matches 1.. run function sacks:ui/row {i:1053}
execute if score @s sack.yellow_poplar_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_stained_glass matches 1.. run function sacks:ui/row {i:1260}
execute if score @s sack.yellow_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_stained_glass_pane matches 1.. run function sacks:ui/row {i:1276}
execute if score @s sack.yellow_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_terracotta matches 1.. run function sacks:ui/row {i:1344}
execute if score @s sack.yellow_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_wool matches 1.. run function sacks:ui/row {i:1521}
execute if score @s sack.yellow_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_wool_slab matches 1.. run function sacks:ui/row {i:1537}
execute if score @s sack.yellow_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_wool_stairs matches 1.. run function sacks:ui/row {i:1553}
execute if score @s sack.yellow_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with Y.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
