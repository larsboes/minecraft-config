# generated from sacks.manifest.ts - do not edit
$execute unless data storage sacks:gear p$(pid)[$(i)] run return 0
$data modify storage sacks:tmp one set from storage sacks:gear p$(pid)[$(i)]
$data remove storage sacks:gear p$(pid)[$(i)]
execute at @s run summon minecraft:item ~ ~ ~ {Tags:["sacks.gear_drop"],PickupDelay:0s,Item:{id:"minecraft:stone"}}
data modify entity @e[type=minecraft:item,tag=sacks.gear_drop,limit=1,sort=nearest] Item set from storage sacks:tmp one
tag @e[type=minecraft:item,tag=sacks.gear_drop] remove sacks.gear_drop
playsound minecraft:item.armor.equip_generic player @s ~ ~ ~ 0.6 1.4
