# generated from sacks.manifest.ts - do not edit
execute unless data storage sacks:tmp gl[0] run return 0
execute if score #gi sacks.calc matches 60.. run return 0
data modify storage sacks:tmp gs set from storage sacks:tmp gl[0]
data remove storage sacks:tmp gl[0]
scoreboard players add #gi sacks.calc 1
function sacks:gear/label
scoreboard players operation #code sacks.calc = #gi sacks.calc
scoreboard players add #code sacks.calc 1000
execute store result storage sacks:arg g.code int 1 run scoreboard players get #code sacks.calc
function sacks:gear/button with storage sacks:arg g
data modify storage sacks:view d.actions[-1].label set from storage sacks:tmp lab
function sacks:gear/rows
