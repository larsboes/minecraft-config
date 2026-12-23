scoreboard players operation #gap vl = #today vl
scoreboard players operation #gap vl -= #trader vl
execute if score #gap vl matches ..4 run return 0
execute if entity @e[type=minecraft:wandering_trader,distance=..48] run return 0
summon minecraft:wandering_trader ~0.5 ~ ~1.5
scoreboard players operation #trader vl = #today vl
tellraw @a[distance=..48] {"text":"A wandering trader heard of this town and came to the bell.","color":"aqua"}
