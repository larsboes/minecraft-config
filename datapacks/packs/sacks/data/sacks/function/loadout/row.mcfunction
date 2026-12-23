# generated from sacks.manifest.ts - do not edit
data modify storage sacks:tmp src set value []
$execute store success score #act sacks.calc if data storage sacks:loadouts p$(pid){active:$(k)}
execute if score #act sacks.calc matches 1 run function sacks:loadout/src_hotbar
$execute if score #act sacks.calc matches 0 run data modify storage sacks:tmp src set from storage sacks:loadouts p$(pid).s$(k)
data modify storage sacks:tmp icons set value [""]
execute unless data storage sacks:tmp src[0] run data modify storage sacks:tmp icons append value {text:"empty",color:"dark_gray"}
function sacks:loadout/icons
data modify storage sacks:arg lo set value {mark:"  ",col:"white",tip:"Click to switch to this set."}
execute if score #act sacks.calc matches 1 run data modify storage sacks:arg lo set value {mark:"▶ ",col:"green",tip:"Your hotbar now."}
$data modify storage sacks:arg lo.k set value $(k)
$data modify storage sacks:arg lo.code set value 7$(k)
data modify storage sacks:arg lo.icons set from storage sacks:tmp icons
function sacks:loadout/row_add with storage sacks:arg lo
