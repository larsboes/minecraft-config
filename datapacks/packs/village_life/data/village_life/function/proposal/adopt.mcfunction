execute unless entity @e[type=minecraft:marker,tag=vl.mine,limit=1] run return run function village_life:note/expired
scoreboard players set #ok vl 1
execute at @e[type=minecraft:marker,tag=vl.mine,limit=1] unless block ~ ~ ~ minecraft:bell run scoreboard players set #ok vl 0
execute if score #ok vl matches 0 run return run function village_life:note/bellgone
execute as @e[type=minecraft:marker,tag=vl.mine,limit=1] at @s run summon minecraft:text_display ~0.5 ~1.6 ~0.5 {Tags:["vl.sign"],billboard:"center",see_through:0b}
scoreboard players set @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.style 0
execute as @e[type=minecraft:marker,tag=vl.mine,limit=1] at @s run function village_life:village/found
function village_life:founded
