schedule function stations:pass 4t replace
execute as @a[scores={stations.placed=1..}] at @s run function stations:placed
execute as @e[type=minecraft:marker,tag=stations.station,scores={stations.time=1..}] at @s run function stations:hold
execute as @a[scores={tickets=1..}] at @s run function stations:trigger
execute as @a at @s run function stations:rider
