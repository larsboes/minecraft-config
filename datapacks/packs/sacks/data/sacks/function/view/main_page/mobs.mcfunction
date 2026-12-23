# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set #pt sacks.calc 0
scoreboard players operation #pt sacks.calc += @s sack.rotten_flesh
scoreboard players operation #pt sacks.calc += @s sack.bone
scoreboard players operation #pt sacks.calc += @s sack.bone_meal
scoreboard players operation #pt sacks.calc += @s sack.string
scoreboard players operation #pt sacks.calc += @s sack.gunpowder
scoreboard players operation #pt sacks.calc += @s sack.spider_eye
scoreboard players operation #pt sacks.calc += @s sack.arrow
scoreboard players operation #pt sacks.calc += @s sack.slime_ball
scoreboard players operation #pt sacks.calc += @s sack.leather
scoreboard players operation #pt sacks.calc += @s sack.feather
scoreboard players operation #pt sacks.calc += @s sack.ender_pearl
scoreboard players operation #pt sacks.calc += @s sack.ink_sac
scoreboard players operation #pt sacks.calc += @s sack.phantom_membrane
scoreboard players operation #pt sacks.calc += @s sack.rabbit_hide
scoreboard players operation #v sacks.calc = #pt sacks.calc
function sacks:fmt
data modify storage sacks:arg n set from storage sacks:fmt out
data modify storage sacks:arg col set value "yellow"
execute if score #pt sacks.calc matches 0 run data modify storage sacks:arg col set value "dark_gray"
function sacks:ui/part/main_page/mobs with storage sacks:arg
