# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 64
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"block/glass"},{"text":" Glass & Light","color":"aqua"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players set #pt sacks.calc 0
scoreboard players operation #pt sacks.calc += @s sack.campfire
scoreboard players operation #pt sacks.calc += @s sack.end_rod
scoreboard players operation #pt sacks.calc += @s sack.glass_pane
scoreboard players operation #pt sacks.calc += @s sack.jack_o_lantern
scoreboard players operation #pt sacks.calc += @s sack.lantern
scoreboard players operation #pt sacks.calc += @s sack.ochre_froglight
scoreboard players operation #pt sacks.calc += @s sack.pearlescent_froglight
scoreboard players operation #pt sacks.calc += @s sack.sea_lantern
scoreboard players operation #pt sacks.calc += @s sack.shroomlight
scoreboard players operation #pt sacks.calc += @s sack.soul_campfire
scoreboard players operation #pt sacks.calc += @s sack.soul_lantern
scoreboard players operation #pt sacks.calc += @s sack.soul_torch
scoreboard players operation #pt sacks.calc += @s sack.tinted_glass
scoreboard players operation #pt sacks.calc += @s sack.torch
scoreboard players operation #pt sacks.calc += @s sack.torchflower
scoreboard players operation #pt sacks.calc += @s sack.torchflower_seeds
scoreboard players operation #pt sacks.calc += @s sack.verdant_froglight
scoreboard players operation #v sacks.calc = #pt sacks.calc
function sacks:fmt
data modify storage sacks:arg total set from storage sacks:fmt out
execute if score #pt sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored here yet. Store everything or Import fills it.","color":"gray"},"width":300}
execute if score #pt sacks.calc matches 1.. run function sacks:ui/part/vault_group_status/v_glass with storage sacks:arg
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
execute if score @s sack.campfire matches 1.. run function sacks:ui/row {i:246}
execute if score @s sack.end_rod matches 1.. run function sacks:ui/row {i:586}
execute if score @s sack.glass_pane matches 1.. run function sacks:ui/row {i:665}
execute if score @s sack.jack_o_lantern matches 1.. run function sacks:ui/row {i:792}
execute if score @s sack.lantern matches 1.. run function sacks:ui/row {i:795}
execute if score @s sack.ochre_froglight matches 1.. run function sacks:ui/row {i:932}
execute if score @s sack.pearlescent_froglight matches 1.. run function sacks:ui/row {i:960}
execute if score @s sack.sea_lantern matches 1.. run function sacks:ui/row {i:1132}
execute if score @s sack.shroomlight matches 1.. run function sacks:ui/row {i:1155}
execute if score @s sack.soul_campfire matches 1.. run function sacks:ui/row {i:1209}
execute if score @s sack.soul_lantern matches 1.. run function sacks:ui/row {i:1210}
execute if score @s sack.soul_torch matches 1.. run function sacks:ui/row {i:1211}
execute if score @s sack.tinted_glass matches 1.. run function sacks:ui/row {i:1319}
execute if score @s sack.torch matches 1.. run function sacks:ui/row {i:1323}
execute if score @s sack.torchflower matches 1.. run function sacks:ui/row {i:1324}
execute if score @s sack.torchflower_seeds matches 1.. run function sacks:ui/row {i:1325}
execute if score @s sack.verdant_froglight matches 1.. run function sacks:ui/row {i:1363}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Vault","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 4"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
