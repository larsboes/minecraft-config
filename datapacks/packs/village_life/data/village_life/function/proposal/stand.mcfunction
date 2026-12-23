execute unless entity @e[type=minecraft:marker,tag=vl.mine,limit=1] run return run function village_life:note/expired
execute align xyz run summon minecraft:marker ~ ~ ~ {Tags:["vl.try"]}
execute as @e[type=minecraft:marker,tag=vl.try,limit=1] at @s run function village_life:site/fits
execute if score #ok vl matches 0 run kill @e[type=minecraft:marker,tag=vl.try]
execute if score #ok vl matches 0 run return run function village_life:note/noroom
execute as @e[type=minecraft:marker,tag=vl.mine,limit=1] at @s run kill @e[tag=vl.ghost,distance=..10]
tp @e[type=minecraft:marker,tag=vl.mine,limit=1] @e[type=minecraft:marker,tag=vl.try,limit=1]
kill @e[type=minecraft:marker,tag=vl.try]
execute as @e[type=minecraft:marker,tag=vl.mine,limit=1] at @s run function village_life:style/pick
execute as @e[type=minecraft:marker,tag=vl.mine,limit=1] at @s run function village_life:post/build
execute as @e[type=minecraft:marker,tag=vl.mine,limit=1] at @s run function village_life:village/found
function village_life:founded
