execute if entity @e[type=minecraft:marker,tag=vl.proposal,distance=..96] run return 0
execute if entity @e[type=minecraft:marker,tag=vl.snooze,distance=..64] run return 0
function village_life:near_village
execute if score #near vl matches 1 run return 0
execute store result score #homes vl if entity @e[type=minecraft:villager,tag=!vl.buried,nbt=!{Tags:["guard_villagers:guard"]},distance=..48,nbt={Brain:{memories:{"minecraft:home":{}}}}]
execute if score #homes vl matches ..2 run return 0
execute as @e[type=minecraft:villager,distance=..48] at @s run function village_life:buried
execute store result score #homes vl if entity @e[type=minecraft:villager,tag=!vl.buried,nbt=!{Tags:["guard_villagers:guard"]},distance=..48,nbt={Brain:{memories:{"minecraft:home":{}}}}]
execute if score #homes vl matches ..2 run return 0
scoreboard players set #at_bell vl 0
function village_life:plan/start
