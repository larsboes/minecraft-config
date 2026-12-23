# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 32
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"block/furnace_side"},{"text":" Smelter","color":"gold"}],"columns":1,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Raw iron, gold and copper are banked as ingots, for 1 coal or charcoal per 8.","color":"white"},"width":300}
execute if score @s sack.u_smelter matches 1 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"✔ Unlocked","color":"dark_green"},"width":300}
execute if score @s sack.u_smelter matches 1 run data modify storage sacks:view d.actions append value {"label":{"text":"‹ Upgrades","color":"aqua"},"width":300,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 2"}}
execute if score @s sack.u_smelter matches 1 run return run function sacks:ui/show with storage sacks:view
execute store result score #ok sacks.calc run function sacks:check/smelter
function sacks:ui/part/cost/smelter/0 with storage sacks:arg
function sacks:ui/part/cost/smelter/1 with storage sacks:arg
function sacks:ui/part/cost/smelter/2 with storage sacks:arg
execute if score #ok sacks.calc matches 1 run data modify storage sacks:view d.actions append value {"label":{"text":"Unlock Smelter","color":"green"},"width":300,"action":{"type":"minecraft:run_command","command":"/trigger sack.buy set 3"},"tooltip":{"text":"Takes the costs above: the sack first, then your inventory.","color":"gray"}}
execute if score #ok sacks.calc matches 0 run data modify storage sacks:view d.actions append value {"label":{"text":"Unlock Smelter: costs missing","color":"dark_gray"},"width":300,"action":{"type":"minecraft:run_command","command":"/trigger sack.buy set 3"},"tooltip":{"text":"Collect the costs shown in red first.","color":"gray"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Upgrades","color":"aqua"},"width":300,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 2"}}
function sacks:ui/show with storage sacks:view
