# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: Q","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.quartz_block matches 1.. run function sacks:ui/row {i:1081}
execute if score @s sack.quartz_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.writable_book matches 1.. run function sacks:ui/row {i:1527}
execute if score @s sack.writable_book matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_quartz_block matches 1.. run function sacks:ui/row {i:309}
execute if score @s sack.chiseled_quartz_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.quartz matches 1.. run function sacks:ui/row {i:99}
execute if score @s sack.quartz matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_quartz_ore matches 1.. run function sacks:ui/row {i:907}
execute if score @s sack.nether_quartz_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.quartz_bricks matches 1.. run function sacks:ui/row {i:1082}
execute if score @s sack.quartz_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.quartz_pillar matches 1.. run function sacks:ui/row {i:1083}
execute if score @s sack.quartz_pillar matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.quartz_slab matches 1.. run function sacks:ui/row {i:1084}
execute if score @s sack.quartz_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.quartz_stairs matches 1.. run function sacks:ui/row {i:1085}
execute if score @s sack.quartz_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_quartz matches 1.. run function sacks:ui/row {i:1193}
execute if score @s sack.smooth_quartz matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_quartz_slab matches 1.. run function sacks:ui/row {i:1194}
execute if score @s sack.smooth_quartz_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_quartz_stairs matches 1.. run function sacks:ui/row {i:1195}
execute if score @s sack.smooth_quartz_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with Q.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
