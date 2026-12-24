function village_life:store/room
$execute if score #room vl matches 1 at @e[type=minecraft:marker,tag=vl.store_open,limit=1] run loot insert ~ ~ ~ loot village_life:work/$(job)/$(tier)_$(focus)
execute if score #room vl matches 1 run scoreboard players add #stored vl 1
$execute if score #room vl matches 0 run loot spawn ~ ~ ~ loot village_life:work/$(job)/$(tier)_$(focus)
execute if score #room vl matches 0 run scoreboard players add #dropped vl 1
scoreboard players remove #n vl 1
execute if score #n vl matches 1.. run function village_life:work/roll with storage village_life:arg
