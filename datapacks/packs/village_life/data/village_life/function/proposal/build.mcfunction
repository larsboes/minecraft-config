execute unless entity @e[type=minecraft:marker,tag=vl.mine,limit=1] run return run function village_life:note/expired
execute as @e[type=minecraft:marker,tag=vl.mine,limit=1] at @s run function village_life:site/fits
execute if score #ok vl matches 0 run tellraw @s {"text":"Something now stands in the way. Here is the next best spot.","color":"gold"}
execute if score #ok vl matches 0 run return run function village_life:proposal/another
execute as @e[type=minecraft:marker,tag=vl.mine,limit=1] at @s run function village_life:post/build
execute as @e[type=minecraft:marker,tag=vl.mine,limit=1] at @s run function village_life:village/found
function village_life:founded
