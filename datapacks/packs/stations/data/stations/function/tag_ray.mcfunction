execute if block ~ ~ ~ minecraft:hopper align xyz positioned ~0.5 ~0.5 ~0.5 run return run function stations:rename
scoreboard players add #steps stations.time 1
execute if score #steps stations.time matches ..60 positioned ^ ^ ^0.1 run function stations:tag_ray
