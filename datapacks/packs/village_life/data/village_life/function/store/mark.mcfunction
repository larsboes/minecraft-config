execute if score #store_n vl >= #stores vl run return 0
execute if entity @e[type=minecraft:marker,tag=vl.private,distance=..0.1] run return 0
execute if entity @e[type=minecraft:marker,tag=vl.store,distance=..0.1] run return 0
summon minecraft:marker ~ ~ ~ {Tags:["vl.store"]}
scoreboard players add #store_n vl 1
