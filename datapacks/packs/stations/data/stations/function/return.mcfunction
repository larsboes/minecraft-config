summon minecraft:item ~ ~ ~ {Tags:["stations.ticket"],PickupDelay:0s,Item:{id:"minecraft:paper",count:1}}
execute at @s run data modify entity @e[type=minecraft:item,tag=stations.ticket,limit=1] Item set from block ~ ~ ~ Items[0]
tag @e[type=minecraft:item,tag=stations.ticket] remove stations.ticket
execute at @s run item replace block ~ ~ ~ container.0 with minecraft:air
tag @a remove stations.guest
