execute unless data entity @s SelectedItem.components."minecraft:lodestone_tracker".target run tellraw @s {"text":"This compass has no Lodestone target.","color":"red"}
execute unless data entity @s SelectedItem.components."minecraft:lodestone_tracker".target run return 0

data modify storage waystones:target dimension set from entity @s SelectedItem.components."minecraft:lodestone_tracker".target.dimension
execute store result storage waystones:target x int 1 run data get entity @s SelectedItem.components."minecraft:lodestone_tracker".target.pos[0]
execute store result storage waystones:target y int 1 run data get entity @s SelectedItem.components."minecraft:lodestone_tracker".target.pos[1]
execute store result storage waystones:target z int 1 run data get entity @s SelectedItem.components."minecraft:lodestone_tracker".target.pos[2]
function waystones:teleport_to with storage waystones:target
