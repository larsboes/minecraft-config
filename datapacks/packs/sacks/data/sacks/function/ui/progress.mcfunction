# generated from sacks.manifest.ts - do not edit
execute if score #ok sacks.calc matches 1 run data modify storage sacks:arg stc set value "green"
execute if score #ok sacks.calc matches 1 run return run data modify storage sacks:arg st set value "ready to buy"
data modify storage sacks:arg stc set value "gray"
function sacks:ui/progress_text with storage sacks:arg
