# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
execute store result score #ok sacks.calc run function sacks:check/mobs
function sacks:ui/progress
function sacks:ui/part/upgrade_row/mobs with storage sacks:arg
