tag @s remove stations.riding
execute on vehicle if entity @s[type=minecraft:minecart] on passengers run tag @s add stations.riding
execute unless entity @s[tag=stations.riding] run return run tag @s remove stations.armed
execute unless entity @e[type=minecraft:marker,tag=stations.station,distance=..16] run return run tag @s add stations.armed
execute unless entity @s[tag=stations.armed] run return 0
execute at @e[type=minecraft:marker,tag=stations.station,distance=..8,sort=nearest,limit=1] run function stations:arrive
