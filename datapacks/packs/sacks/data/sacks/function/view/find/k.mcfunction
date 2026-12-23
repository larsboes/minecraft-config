# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: K","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.dried_kelp matches 1.. run function sacks:ui/row {i:563}
execute if score @s sack.dried_kelp matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dried_kelp_block matches 1.. run function sacks:ui/row {i:564}
execute if score @s sack.dried_kelp_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.kelp matches 1.. run function sacks:ui/row {i:77}
execute if score @s sack.kelp matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ominous_trial_key matches 1.. run function sacks:ui/row {i:945}
execute if score @s sack.ominous_trial_key matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.trial_key matches 1.. run function sacks:ui/row {i:1367}
execute if score @s sack.trial_key matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with K.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
