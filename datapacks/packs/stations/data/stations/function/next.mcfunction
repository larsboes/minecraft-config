execute unless data storage stations:io papers[0] run return 0
data modify storage stations:io name set from entity @e[type=minecraft:marker,tag=stations.station,distance=..0.4,limit=1] data.name
scoreboard players set #other stations.time 1
execute if data storage stations:io papers[0].components."minecraft:custom_name" store success score #other stations.time run data modify storage stations:io name set from storage stations:io papers[0].components."minecraft:custom_name"
data modify storage stations:io slot set from storage stations:io papers[0].Slot
data remove storage stations:io papers[0]
execute if score #other stations.time matches 1.. run return run function stations:next
execute store result storage stations:take slot int 1 run data get storage stations:io slot
function stations:take with storage stations:take
