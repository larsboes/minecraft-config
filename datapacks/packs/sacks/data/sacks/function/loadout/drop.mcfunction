# generated from sacks.manifest.ts - do not edit
$execute unless data storage sacks:loadouts p$(pid).s$(t)[{Slot:$(n)b}] run return 0
$data modify storage sacks:tmp one set from storage sacks:loadouts p$(pid).s$(t)[{Slot:$(n)b}]
data remove storage sacks:tmp one.Slot
execute at @s run summon minecraft:item ~ ~ ~ {Tags:["sacks.loadout_drop"],PickupDelay:0s,Item:{id:"minecraft:stone"}}
data modify entity @e[type=minecraft:item,tag=sacks.loadout_drop,limit=1,sort=nearest] Item set from storage sacks:tmp one
tag @e[type=minecraft:item,tag=sacks.loadout_drop] remove sacks.loadout_drop
