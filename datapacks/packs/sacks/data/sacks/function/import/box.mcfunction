# generated from sacks.manifest.ts - do not edit
$item replace entity @e[type=minecraft:armor_stand,tag=sacks.box,limit=1] weapon.mainhand from entity @s $(slot)
data modify entity @e[type=minecraft:armor_stand,tag=sacks.box,limit=1] equipment.mainhand.id set value "minecraft:shulker_box"
$data modify storage sacks:tmp box set value "$(slot)"
data modify storage sacks:tmp list set value []
data modify storage sacks:tmp list set from entity @e[type=minecraft:armor_stand,tag=sacks.box,limit=1] equipment.mainhand.components."minecraft:container"
data modify storage sacks:tmp kept set value []
function sacks:import/entries
data modify entity @e[type=minecraft:armor_stand,tag=sacks.box,limit=1] equipment.mainhand.components."minecraft:container" set from storage sacks:tmp kept
execute if data storage sacks:tmp kept[0] run return run function sacks:import/put_box with storage sacks:tmp
data modify storage sacks:tmp st set value {count:1}
data modify storage sacks:tmp st.id set from entity @e[type=minecraft:armor_stand,tag=sacks.box,limit=1] equipment.mainhand.id
function sacks:bank/stack
execute if score #take sacks.calc matches 1 run scoreboard players add #boxes sacks.calc 1
execute if score #take sacks.calc matches 1 run scoreboard players remove #imported sacks.calc 1
execute if score #take sacks.calc matches 1 run return run function sacks:import/drop_box with storage sacks:tmp
function sacks:import/put_box with storage sacks:tmp
