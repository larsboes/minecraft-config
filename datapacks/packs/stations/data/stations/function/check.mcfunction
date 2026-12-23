execute unless block ~ ~ ~ minecraft:hopper run return run function stations:forget
execute unless data block ~ ~ ~ CustomName run return run function stations:forget
execute if score @s stations.time matches 1.. run return 0
execute store success score #changed stations.time run data modify entity @s data.name set from block ~ ~ ~ CustomName
execute if score #changed stations.time matches 1 if data entity @s data.id run function stations:remove with entity @s data
execute if score #changed stations.time matches 1 run data remove entity @s data.id
execute unless data entity @s data.id run function stations:index
