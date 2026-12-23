execute unless entity @e[type=minecraft:marker,tag=vl.mine,limit=1] run return run function village_life:note/expired
execute as @e[type=minecraft:marker,tag=vl.mine,limit=1] at @s run summon minecraft:marker ~ ~ ~ {Tags:["vl.reject"]}
execute as @e[type=minecraft:marker,tag=vl.mine,limit=1] at @s run kill @e[tag=vl.ghost,distance=..10]
scoreboard players set @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.kind 1
scoreboard players set @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.ttl 45
execute as @e[type=minecraft:marker,tag=vl.mine,limit=1] run function village_life:proposal/to_middle
execute as @e[type=minecraft:marker,tag=vl.mine,limit=1] at @s run function village_life:site/search
execute as @e[type=minecraft:marker,tag=vl.mine,limit=1] at @s run function village_life:proposal/preview
function village_life:proposal/dialog
