schedule function stations:directory 100t replace
scoreboard players enable @a tickets
execute as @e[type=minecraft:marker,tag=stations.station] at @s run function stations:check
