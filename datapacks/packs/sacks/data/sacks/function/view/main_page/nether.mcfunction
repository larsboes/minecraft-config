# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set #pt sacks.calc 0
scoreboard players operation #pt sacks.calc += @s sack.basalt
scoreboard players operation #pt sacks.calc += @s sack.blackstone
scoreboard players operation #pt sacks.calc += @s sack.soul_sand
scoreboard players operation #pt sacks.calc += @s sack.soul_soil
scoreboard players operation #pt sacks.calc += @s sack.quartz
scoreboard players operation #pt sacks.calc += @s sack.glowstone_dust
scoreboard players operation #pt sacks.calc += @s sack.magma_cream
scoreboard players operation #pt sacks.calc += @s sack.blaze_rod
scoreboard players operation #pt sacks.calc += @s sack.nether_wart
scoreboard players operation #pt sacks.calc += @s sack.crimson_stem
scoreboard players operation #pt sacks.calc += @s sack.warped_stem
scoreboard players operation #pt sacks.calc += @s sack.crying_obsidian
scoreboard players operation #pt sacks.calc += @s sack.end_stone
scoreboard players operation #pt sacks.calc += @s sack.chorus_fruit
scoreboard players operation #v sacks.calc = #pt sacks.calc
function sacks:fmt
data modify storage sacks:arg n set from storage sacks:fmt out
data modify storage sacks:arg col set value "yellow"
execute if score #pt sacks.calc matches 0 run data modify storage sacks:arg col set value "dark_gray"
function sacks:ui/part/main_page/nether with storage sacks:arg
