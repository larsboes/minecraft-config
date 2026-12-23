# generated from sacks.manifest.ts - do not edit
execute unless data storage sacks:tmp list[0] run return 0
data modify storage sacks:tmp e set from storage sacks:tmp list[0]
data remove storage sacks:tmp list[0]
data modify storage sacks:tmp st set from storage sacks:tmp e.item
function sacks:bank/stack
execute if score #left sacks.calc matches 1.. store result storage sacks:tmp e.item.count int 1 run scoreboard players get #left sacks.calc
execute if score #left sacks.calc matches 1.. run data modify storage sacks:tmp kept append from storage sacks:tmp e
function sacks:import/entries
