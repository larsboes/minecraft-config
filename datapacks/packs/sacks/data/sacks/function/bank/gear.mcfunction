# generated from sacks.manifest.ts - do not edit
execute if data storage sacks:tmp st.components."minecraft:custom_data".sack run return 0
data modify storage sacks:tmp g set from storage sacks:tmp st
data remove storage sacks:tmp g.Slot
execute store result storage sacks:tmp gp.pid int 1 run scoreboard players get @s sack.pid
function sacks:gear/add with storage sacks:tmp gp
scoreboard players operation #take sacks.calc = #left sacks.calc
scoreboard players set #left sacks.calc 0
scoreboard players operation #imported sacks.calc += #take sacks.calc
