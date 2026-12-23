# generated from sacks.manifest.ts - do not edit
scoreboard players set #take sacks.calc 0
execute store result score #left sacks.calc run data get storage sacks:tmp st.count
execute if score #left sacks.calc matches 0 run scoreboard players set #left sacks.calc 1
execute if data storage sacks:tmp st.components run return run function sacks:bank/gear
data modify storage sacks:tmp key set string storage sacks:tmp st.id 10
execute store result score #found sacks.calc run function sacks:bank/find with storage sacks:tmp
execute unless score #found sacks.calc matches 1 run return 0
function sacks:item/load with storage sacks:tmp
function sacks:item/count with storage sacks:arg it
scoreboard players operation #take sacks.calc = @s sack.cap
scoreboard players operation #take sacks.calc -= #c sacks.calc
scoreboard players operation #take sacks.calc < #left sacks.calc
execute if score #take sacks.calc matches ..0 run return run scoreboard players set #take sacks.calc 0
function sacks:item/add with storage sacks:arg it
scoreboard players operation #left sacks.calc -= #take sacks.calc
scoreboard players operation #imported sacks.calc += #take sacks.calc
