execute if entity @e[type=minecraft:marker,tag=vl.private,distance=..0.1] run return 0
execute unless entity @e[type=minecraft:marker,tag=vl.store,distance=..0.1] run summon minecraft:marker ~ ~ ~ {Tags:["vl.route"]}
tag @e[type=minecraft:marker,tag=vl.store,distance=..0.1] add vl.route
