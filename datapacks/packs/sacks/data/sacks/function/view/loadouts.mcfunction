# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 6
execute store result storage sacks:tmp lo.pid int 1 run scoreboard players get @s sack.pid
function sacks:loadout/init with storage sacks:tmp lo
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/iron_pickaxe"},{"text":" Hotbar loadouts","color":"aqua"}],"columns":1,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Pick a set: your hotbar goes into the active set and the set you pick comes out. The sack stays in its slot.","color":"gray"},"width":300}
data modify storage sacks:tmp lo.k set value 1
function sacks:loadout/row with storage sacks:tmp lo
data modify storage sacks:tmp lo.k set value 2
function sacks:loadout/row with storage sacks:tmp lo
data modify storage sacks:tmp lo.k set value 3
function sacks:loadout/row with storage sacks:tmp lo
data modify storage sacks:tmp lo.k set value 4
function sacks:loadout/row with storage sacks:tmp lo
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":300,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
