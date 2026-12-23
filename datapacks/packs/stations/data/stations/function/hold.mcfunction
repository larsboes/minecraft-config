scoreboard players remove @s stations.time 4
execute if score @s stations.time matches 1.. run return 0
execute unless data block ~ ~ ~ Items[0] run return 0
execute positioned ~ ~1 ~ if entity @a[tag=stations.guest,distance=..24] at @a[tag=stations.guest,distance=..24,limit=1] run return run function stations:return
function stations:return
