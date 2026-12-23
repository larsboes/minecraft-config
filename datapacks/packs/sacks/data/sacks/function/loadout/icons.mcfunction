# generated from sacks.manifest.ts - do not edit
execute unless data storage sacks:tmp src[0] run return 0
data modify storage sacks:tmp key set string storage sacks:tmp src[0].id 10
data remove storage sacks:tmp src[0]
execute store result score #found sacks.calc run function sacks:bank/find with storage sacks:tmp
execute if score #found sacks.calc matches 1 run function sacks:item/load with storage sacks:tmp
execute if score #found sacks.calc matches 1 run data modify storage sacks:tmp icons append value {object:"atlas",sprite:""}
execute if score #found sacks.calc matches 1 run data modify storage sacks:tmp icons[-1].sprite set from storage sacks:arg it.sprite
execute if score #found sacks.calc matches 1 run data modify storage sacks:tmp icons append value " "
function sacks:loadout/icons
