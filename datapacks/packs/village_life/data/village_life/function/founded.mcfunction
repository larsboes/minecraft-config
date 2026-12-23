tag @e[type=minecraft:marker,tag=vl.here] remove vl.here
tag @e[type=minecraft:marker,tag=vl.mine,limit=1] add vl.here
scoreboard players set #founding vl 1
function village_life:village/refresh
scoreboard players set #founding vl 0
title @s times 10 60 20
function village_life:name/title with storage village_life:arg
title @s subtitle {"text":"A new village","color":"yellow"}
tellraw @s [{"text":"A new village joins your realm. ","color":"green"},{"text":"Ring its bell to open the village panel.","color":"gray"}]
playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
execute as @e[type=minecraft:villager,distance=..48] at @s run particle minecraft:happy_villager ~ ~2 ~ 0.3 0.3 0.3 0 4
execute if entity @s[tag=vl.modui] run function village_life:panel/open
