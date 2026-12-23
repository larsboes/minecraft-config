# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: V","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.desert_village_map matches 1.. run function sacks:ui/row {i:519}
execute if score @s sack.desert_village_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lily_of_the_valley matches 1.. run function sacks:ui/row {i:822}
execute if score @s sack.lily_of_the_valley matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.plains_village_map matches 1.. run function sacks:ui/row {i:968}
execute if score @s sack.plains_village_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.savanna_village_map matches 1.. run function sacks:ui/row {i:1124}
execute if score @s sack.savanna_village_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sculk_vein matches 1.. run function sacks:ui/row {i:1131}
execute if score @s sack.sculk_vein matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.snowy_village_map matches 1.. run function sacks:ui/row {i:1208}
execute if score @s sack.snowy_village_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.taiga_village_map matches 1.. run function sacks:ui/row {i:1298}
execute if score @s sack.taiga_village_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.twisting_vines matches 1.. run function sacks:ui/row {i:1362}
execute if score @s sack.twisting_vines matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.verdant_froglight matches 1.. run function sacks:ui/row {i:1363}
execute if score @s sack.verdant_froglight matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.vine matches 1.. run function sacks:ui/row {i:1365}
execute if score @s sack.vine matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weeping_vines matches 1.. run function sacks:ui/row {i:1446}
execute if score @s sack.weeping_vines matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with V.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
