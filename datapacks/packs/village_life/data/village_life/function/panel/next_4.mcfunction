scoreboard players operation #bar_v vl = #villagers vl
scoreboard players set #bar_t vl 22
function village_life:panel/bar_v
scoreboard players operation #bar_v vl = #done vl
scoreboard players set #bar_t vl 10
function village_life:panel/bar_q
execute store result storage village_life:arg villagers int 1 run scoreboard players get #villagers vl
execute store result storage village_life:arg done int 1 run scoreboard players get #done vl
function village_life:ui/part/next_4 with storage village_life:arg
