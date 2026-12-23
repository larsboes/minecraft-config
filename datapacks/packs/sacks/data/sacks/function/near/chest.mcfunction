# generated from sacks.manifest.ts - do not edit
data modify storage sacks:tmp list set value []
data modify storage sacks:tmp list set from block ~ ~ ~ Items
execute unless data storage sacks:tmp list[0] run return 0
scoreboard players operation #before sacks.calc = #imported sacks.calc
data modify storage sacks:tmp kept set value []
function sacks:near/entries
data modify block ~ ~ ~ Items set from storage sacks:tmp kept
execute if score #imported sacks.calc > #before sacks.calc run scoreboard players add #chests sacks.calc 1
execute if data storage sacks:tmp kept[0] run scoreboard players add #partial sacks.calc 1
