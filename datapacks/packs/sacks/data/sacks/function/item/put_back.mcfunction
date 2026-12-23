# generated from sacks.manifest.ts - do not edit
function sacks:item/count with storage sacks:arg it
scoreboard players operation #before sacks.calc = #c sacks.calc
execute if data storage sacks:arg it{c:1b} run function sacks:item/keep_clear with storage sacks:arg it
execute if data storage sacks:arg it{c:0b} run function sacks:item/bank_carried
function sacks:item/count with storage sacks:arg it
execute if score #c sacks.calc > #before sacks.calc run playsound minecraft:item.bundle.insert player @s ~ ~ ~ 0.6 1
function sacks:view/item
