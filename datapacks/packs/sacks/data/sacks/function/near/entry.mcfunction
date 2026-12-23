# generated from sacks.manifest.ts - do not edit
execute if data storage sacks:tmp st.components."minecraft:container"[0] run return run data modify storage sacks:tmp kept append from storage sacks:tmp st
function sacks:bank/stack
execute if score #left sacks.calc matches 1.. store result storage sacks:tmp st.count int 1 run scoreboard players get #left sacks.calc
execute if score #left sacks.calc matches 1.. run data modify storage sacks:tmp kept append from storage sacks:tmp st
