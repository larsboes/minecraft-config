# A ticket in the hopper belongs to a rider: wait until it is back.
execute if entity @e[type=minecraft:marker,tag=stations.station,scores={stations.time=1..},distance=..0.4] run return 0
data modify block ~ ~ ~ CustomName set from entity @s SelectedItem.components."minecraft:custom_name"
execute if entity @s[gamemode=!creative] run item modify entity @s weapon.mainhand stations:minus_one
kill @e[type=minecraft:marker,tag=stations.station,distance=..0.4]
function stations:found
