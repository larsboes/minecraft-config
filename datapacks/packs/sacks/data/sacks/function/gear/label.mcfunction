# generated from sacks.manifest.ts - do not edit
data modify storage sacks:tmp lab set value [""]
data modify storage sacks:tmp key set string storage sacks:tmp gs.id 10
execute store result score #found sacks.calc run function sacks:bank/find with storage sacks:tmp
execute if score #found sacks.calc matches 1 run function sacks:item/load with storage sacks:tmp
execute if score #found sacks.calc matches 1 run data modify storage sacks:tmp lab append value {object:"atlas",sprite:""}
execute if score #found sacks.calc matches 1 run data modify storage sacks:tmp lab[-1].sprite set from storage sacks:arg it.sprite
data modify storage sacks:tmp lab append value " "
execute if data storage sacks:tmp gs.components."minecraft:custom_name" run data modify storage sacks:tmp lab append from storage sacks:tmp gs.components."minecraft:custom_name"
execute unless data storage sacks:tmp gs.components."minecraft:custom_name" if score #found sacks.calc matches 1 run data modify storage sacks:tmp lab append from storage sacks:arg it.label
execute unless data storage sacks:tmp gs.components."minecraft:custom_name" if score #found sacks.calc matches 0 run data modify storage sacks:tmp lab append from storage sacks:tmp key
execute if data storage sacks:tmp gs.count unless data storage sacks:tmp gs{count:1} run function sacks:gear/count with storage sacks:tmp gs
execute if data storage sacks:tmp gs.components."minecraft:enchantments" run data modify storage sacks:tmp lab append value {text:" ✦",color:"light_purple"}
execute if data storage sacks:tmp gs.components."minecraft:stored_enchantments" run data modify storage sacks:tmp lab append value {text:" ✦",color:"light_purple"}
