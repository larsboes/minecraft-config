execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 24 unless entity @s[distance=6..19] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 28 unless entity @s[distance=6..23] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 32 unless entity @s[distance=6..27] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 36 unless entity @s[distance=6..31] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 40 unless entity @s[distance=6..35] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 44 unless entity @s[distance=6..39] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 48 unless entity @s[distance=6..43] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 52 unless entity @s[distance=6..47] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 56 unless entity @s[distance=6..51] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 60 unless entity @s[distance=6..55] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 64 unless entity @s[distance=6..59] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 68 unless entity @s[distance=6..63] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 72 unless entity @s[distance=6..67] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 76 unless entity @s[distance=6..71] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 80 unless entity @s[distance=6..75] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 84 unless entity @s[distance=6..79] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 88 unless entity @s[distance=6..83] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 92 unless entity @s[distance=6..87] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 96 unless entity @s[distance=6..91] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 100 unless entity @s[distance=6..95] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 104 unless entity @s[distance=6..99] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 108 unless entity @s[distance=6..103] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 112 unless entity @s[distance=6..107] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 116 unless entity @s[distance=6..111] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 120 unless entity @s[distance=6..115] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 124 unless entity @s[distance=6..119] run return 0
execute if score @s vl.bld_stage matches -1 if score @s vl.radius matches 128 unless entity @s[distance=6..123] run return 0
execute unless loaded ~-2 ~ ~-2 run return 0
execute unless loaded ~-2 ~ ~2 run return 0
execute unless loaded ~2 ~ ~-2 run return 0
execute unless loaded ~2 ~ ~2 run return 0
execute unless loaded ~ ~ ~-3 run return 0
execute if entity @a[distance=..5] run return 0
execute if entity @e[type=minecraft:villager,distance=..4] run return 0
execute if entity @e[type=minecraft:armor_stand,distance=..4] run return 0
execute if score @s vl.bld_stage matches -1..0 run return run function village_life:build/fits
execute if score @s vl.bld_active matches 1 run function village_life:build/clear_1
execute if score @s vl.bld_active matches 2 run function village_life:build/clear_2
execute if score @s vl.bld_active matches 3 run function village_life:build/clear_3
execute if score @s vl.bld_active matches 4 run function village_life:build/clear_4
execute if score @s vl.bld_active matches 5 run function village_life:build/clear_5
execute if score @s vl.bld_active matches 6 run function village_life:build/clear_6
execute if score @s vl.bld_active matches 7 run function village_life:build/clear_7
execute if score @s vl.bld_active matches 8 run function village_life:build/clear_8
