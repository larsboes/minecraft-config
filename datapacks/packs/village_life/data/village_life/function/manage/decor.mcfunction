execute unless block ~ ~ ~ #village_life:workstations run return run scoreboard players set #msg vl 5
execute unless entity @e[type=minecraft:marker,tag=vl.decor,distance=..0.1] run summon minecraft:marker ~ ~ ~ {Tags:["vl.decor"]}
tag @e[type=minecraft:marker,tag=vl.here,limit=1] add vl.managed
scoreboard players set @e[type=minecraft:marker,tag=vl.here,limit=1] vl.jpage 0
