# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 7
execute store result storage sacks:tmp gp.pid int 1 run scoreboard players get @s sack.pid
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/diamond_pickaxe"},{"text":" Gear","color":"dark_aqua"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
data modify storage sacks:tmp gl set value []
function sacks:gear/load with storage sacks:tmp gp
execute unless data storage sacks:tmp gl[0] run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing here yet. Store everything puts the tools, armour and other items with their own data from your inventory rows here; Import takes them out of shulker boxes.","color":"gray"},"width":300}
execute if data storage sacks:tmp gl[0] run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Items that keep their own data: enchantments, names, wear. Click one to take it out.","color":"gray"},"width":300}
scoreboard players set #gi sacks.calc 0
function sacks:gear/rows
execute if data storage sacks:tmp gl[0] run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Only the first 60 are shown: take some out to see the rest.","color":"gold"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
