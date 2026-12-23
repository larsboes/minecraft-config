$item replace block ~ ~ ~ container.0 from entity @s container.$(slot) stations:one
execute unless data block ~ ~ ~ Items[0] run return 0
$item modify entity @s container.$(slot) stations:minus_one
scoreboard players set @e[type=minecraft:marker,tag=stations.station,distance=..0.4] stations.time 120
tag @a remove stations.guest
tag @s add stations.guest
title @s actionbar {"text":"Ticket taken. Next stop: your station","color":"gold"}
playsound minecraft:block.note_block.chime master @s ~ ~ ~ 1 1.2
