# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 13
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"block/dirt"},{"text":" Earth","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players set #pt sacks.calc 0
scoreboard players operation #pt sacks.calc += @s sack.dirt
scoreboard players operation #pt sacks.calc += @s sack.coarse_dirt
scoreboard players operation #pt sacks.calc += @s sack.rooted_dirt
scoreboard players operation #pt sacks.calc += @s sack.mud
scoreboard players operation #pt sacks.calc += @s sack.gravel
scoreboard players operation #pt sacks.calc += @s sack.sand
scoreboard players operation #pt sacks.calc += @s sack.red_sand
scoreboard players operation #pt sacks.calc += @s sack.clay_ball
scoreboard players operation #pt sacks.calc += @s sack.flint
scoreboard players operation #pt sacks.calc += @s sack.moss_block
scoreboard players operation #pt sacks.calc += @s sack.snowball
scoreboard players operation #v sacks.calc = #pt sacks.calc
function sacks:fmt
data modify storage sacks:arg total set from storage sacks:fmt out
scoreboard players operation #v sacks.calc = @s sack.cap
function sacks:fmt
data modify storage sacks:arg cap set from storage sacks:fmt out
execute if score #pt sacks.calc matches 1.. run function sacks:ui/part/page_status/earth with storage sacks:arg
execute if score #pt sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored here yet. Pick up any of these and it goes into the sack.","color":"gray"},"width":300}
data modify storage sacks:arg empty set value []
scoreboard players set #empty sacks.calc 0
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
execute if score @s sack.dirt matches 1.. run function sacks:ui/row {i:33}
execute unless score @s sack.dirt matches 1.. run data modify storage sacks:arg empty append value {"text":"\nDirt","color":"gray"}
execute unless score @s sack.dirt matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.coarse_dirt matches 1.. run function sacks:ui/row {i:34}
execute unless score @s sack.coarse_dirt matches 1.. run data modify storage sacks:arg empty append value {"text":"\nCoarse Dirt","color":"gray"}
execute unless score @s sack.coarse_dirt matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.rooted_dirt matches 1.. run function sacks:ui/row {i:35}
execute unless score @s sack.rooted_dirt matches 1.. run data modify storage sacks:arg empty append value {"text":"\nRooted Dirt","color":"gray"}
execute unless score @s sack.rooted_dirt matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.mud matches 1.. run function sacks:ui/row {i:36}
execute unless score @s sack.mud matches 1.. run data modify storage sacks:arg empty append value {"text":"\nMud","color":"gray"}
execute unless score @s sack.mud matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.gravel matches 1.. run function sacks:ui/row {i:37}
execute unless score @s sack.gravel matches 1.. run data modify storage sacks:arg empty append value {"text":"\nGravel","color":"gray"}
execute unless score @s sack.gravel matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.sand matches 1.. run function sacks:ui/row {i:38}
execute unless score @s sack.sand matches 1.. run data modify storage sacks:arg empty append value {"text":"\nSand","color":"gray"}
execute unless score @s sack.sand matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.red_sand matches 1.. run function sacks:ui/row {i:39}
execute unless score @s sack.red_sand matches 1.. run data modify storage sacks:arg empty append value {"text":"\nRed Sand","color":"gray"}
execute unless score @s sack.red_sand matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.clay_ball matches 1.. run function sacks:ui/row {i:40}
execute unless score @s sack.clay_ball matches 1.. run data modify storage sacks:arg empty append value {"text":"\nClay","color":"gray"}
execute unless score @s sack.clay_ball matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.flint matches 1.. run function sacks:ui/row {i:41}
execute unless score @s sack.flint matches 1.. run data modify storage sacks:arg empty append value {"text":"\nFlint","color":"gray"}
execute unless score @s sack.flint matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.moss_block matches 1.. run function sacks:ui/row {i:42}
execute unless score @s sack.moss_block matches 1.. run data modify storage sacks:arg empty append value {"text":"\nMoss Block","color":"gray"}
execute unless score @s sack.moss_block matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.snowball matches 1.. run function sacks:ui/row {i:43}
execute unless score @s sack.snowball matches 1.. run data modify storage sacks:arg empty append value {"text":"\nSnowball","color":"gray"}
execute unless score @s sack.snowball matches 1.. run scoreboard players add #empty sacks.calc 1
execute store result storage sacks:arg e int 1 run scoreboard players get #empty sacks.calc
execute if score #empty sacks.calc matches 1.. run function sacks:ui/part/page_empty/earth with storage sacks:arg
data modify storage sacks:view d.actions append value {"label":{"text":"‹ All pages","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
