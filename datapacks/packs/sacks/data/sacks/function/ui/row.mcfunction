# generated from sacks.manifest.ts - do not edit
$data modify storage sacks:tmp i set value $(i)
function sacks:item/load with storage sacks:tmp
function sacks:item/count with storage sacks:arg it
scoreboard players operation #v sacks.calc = #c sacks.calc
function sacks:fmt
data modify storage sacks:arg it.cnt set from storage sacks:fmt out
data modify storage sacks:arg it.col set value "yellow"
data modify storage sacks:arg it.tip set value "Click to take some out."
execute if score #c sacks.calc >= #q sacks.calc run data modify storage sacks:arg it.col set value "gold"
execute if score #c sacks.calc >= #q sacks.calc run data modify storage sacks:arg it.tip set value "Nearly full: Upgrades raise the capacity."
execute if score #c sacks.calc >= @s sack.cap run data modify storage sacks:arg it.col set value "red"
execute if score #c sacks.calc >= @s sack.cap run data modify storage sacks:arg it.tip set value "Full: Upgrades raise the capacity."
execute if score #c sacks.calc matches 0 run data modify storage sacks:arg it.col set value "dark_gray"
execute if score #c sacks.calc matches 0 run data modify storage sacks:arg it.tip set value "None stored."
function sacks:ui/row_add with storage sacks:arg it
