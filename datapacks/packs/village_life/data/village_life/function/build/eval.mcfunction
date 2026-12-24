execute if entity @e[tag=vl.bld_ghost,distance=..6] run return 0
function village_life:build/fits
execute if score #ok vl matches 0 run return 0
execute if score #radius vl matches 24 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..19] run return 0
execute if score #radius vl matches 28 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..23] run return 0
execute if score #radius vl matches 32 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..27] run return 0
execute if score #radius vl matches 36 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..31] run return 0
execute if score #radius vl matches 40 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..35] run return 0
execute if score #radius vl matches 44 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..39] run return 0
execute if score #radius vl matches 48 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..43] run return 0
execute if score #radius vl matches 52 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..47] run return 0
execute if score #radius vl matches 56 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..51] run return 0
execute if score #radius vl matches 60 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..55] run return 0
execute if score #radius vl matches 64 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..59] run return 0
execute if score #radius vl matches 68 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..63] run return 0
execute if score #radius vl matches 72 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..67] run return 0
execute if score #radius vl matches 76 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..71] run return 0
execute if score #radius vl matches 80 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..75] run return 0
execute if score #radius vl matches 84 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..79] run return 0
execute if score #radius vl matches 88 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..83] run return 0
execute if score #radius vl matches 92 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..87] run return 0
execute if score #radius vl matches 96 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..91] run return 0
execute if score #radius vl matches 100 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..95] run return 0
execute if score #radius vl matches 104 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..99] run return 0
execute if score #radius vl matches 108 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..103] run return 0
execute if score #radius vl matches 112 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..107] run return 0
execute if score #radius vl matches 116 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..111] run return 0
execute if score #radius vl matches 120 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..115] run return 0
execute if score #radius vl matches 124 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..119] run return 0
execute if score #radius vl matches 128 unless entity @e[type=minecraft:marker,tag=vl.here,distance=6..123] run return 0
scoreboard players add #hits vl 1
scoreboard players set #s vl 0
execute if block ~-1 ~-1 ~-3 #village_life:path run scoreboard players add #s vl 4
execute if block ~0 ~-1 ~-3 #village_life:path run scoreboard players add #s vl 4
execute if block ~1 ~-1 ~-3 #village_life:path run scoreboard players add #s vl 4
execute if score #s vl > #best vl run tp @e[type=minecraft:marker,tag=vl.plot,limit=1] ~ ~ ~
scoreboard players operation #best vl > #s vl
