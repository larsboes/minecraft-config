data modify storage village_life:arg ui set value {}
execute store result storage village_life:arg ui.kind int 1 run scoreboard players get @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.kind
data modify storage village_life:arg ui.n set from storage village_life:arg n
data modify storage village_life:arg ui.r set from storage village_life:arg r
data modify storage village_life:arg ui.dist set from storage village_life:arg dist
data modify storage village_life:arg ui.dir set from storage village_life:arg dir
data modify storage village_life:arg ui.x set from storage village_life:arg x
data modify storage village_life:arg ui.y set from storage village_life:arg y
data modify storage village_life:arg ui.z set from storage village_life:arg z
execute store result storage village_life:arg ui.style int 1 run scoreboard players get @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.style
execute store result storage village_life:arg pid int 1 run scoreboard players get @s vl.pid
function village_life:ui/put with storage village_life:arg
scoreboard players set @s vl.uiopen 2
