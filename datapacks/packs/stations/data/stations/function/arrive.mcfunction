tag @s remove stations.armed
execute unless block ~ ~ ~ minecraft:hopper run return run execute as @e[type=minecraft:marker,tag=stations.station,distance=..0.4] run function stations:forget
execute if data block ~ ~ ~ Items[0] run return 0
data modify storage stations:io papers set value []
data modify storage stations:io papers append from entity @s Inventory[{id:"minecraft:paper"}]
function stations:next
