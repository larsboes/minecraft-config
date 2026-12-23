# generated from sacks.manifest.ts - do not edit
function sacks:item/count with storage sacks:arg it
scoreboard players operation #n sacks.calc < #c sacks.calc
execute if score #n sacks.calc matches ..0 run function sacks:item/none with storage sacks:arg it
execute if score #n sacks.calc matches ..0 run return run function sacks:view/item
function sacks:item/sub with storage sacks:arg it
execute if data storage sacks:arg it{c:1b} run function sacks:item/keep_add with storage sacks:arg it
execute store result storage sacks:arg it.n int 1 run scoreboard players get #n sacks.calc
function sacks:item/give with storage sacks:arg it
function sacks:item/took with storage sacks:arg it
playsound minecraft:entity.item.pickup player @s ~ ~ ~ 0.4 1
function sacks:view/item
