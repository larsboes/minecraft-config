kill @e[type=minecraft:marker,tag=vl.store]
scoreboard players set #store_n vl 0
function village_life:store/shared with storage village_life:arg
execute at @e[type=minecraft:marker,tag=vl.here,limit=1] run function village_life:store/search
execute store result score #store_c vl if entity @e[type=minecraft:marker,tag=vl.store]
scoreboard players set #store vl 0
execute if score #store_c vl matches 1.. run scoreboard players set #store vl 1
scoreboard players operation #cap vl = #store_c vl
scoreboard players set #slot_size vl 27
scoreboard players operation #cap vl *= #slot_size vl
scoreboard players set #used vl 0
execute if score #store vl matches 1 as @e[type=minecraft:marker,tag=vl.store] at @s run function village_life:store/count_one
