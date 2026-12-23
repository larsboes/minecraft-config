scoreboard players operation #bar_v vl = #villagers vl
scoreboard players set #bar_t vl 28
function village_life:panel/bar_v
scoreboard players operation #bar_v vl = #done vl
scoreboard players set #bar_t vl 15
function village_life:panel/bar_q
execute store result storage village_life:arg villagers int 1 run scoreboard players get #villagers vl
execute store result storage village_life:arg done int 1 run scoreboard players get #done vl
function village_life:ui/part/next_5 with storage village_life:arg
