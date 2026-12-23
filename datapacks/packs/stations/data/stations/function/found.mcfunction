execute unless data block ~ ~ ~ CustomName run return 0
execute if entity @e[type=minecraft:marker,tag=stations.station,distance=..0.4] run return 0
summon minecraft:marker ~ ~ ~ {Tags:["stations.station","stations.new"]}
data modify entity @e[type=minecraft:marker,tag=stations.new,distance=..0.4,limit=1] data.name set from block ~ ~ ~ CustomName
tag @e[type=minecraft:marker,tag=stations.new] remove stations.new
tellraw @s {"text":"Station ready. A paper with the same name is its ticket.","color":"green"}
playsound minecraft:block.note_block.bell master @s ~ ~ ~ 0.7 1.2
