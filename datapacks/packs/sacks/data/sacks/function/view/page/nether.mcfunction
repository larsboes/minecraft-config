# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
execute unless score @s sack.u_nether matches 1 run return run function sacks:view/up/nether
scoreboard players set @s sack.last 17
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/blaze_rod"},{"text":" Nether & End","color":"dark_purple"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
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
data modify storage sacks:arg total set from storage sacks:fmt out
scoreboard players operation #v sacks.calc = @s sack.cap
function sacks:fmt
data modify storage sacks:arg cap set from storage sacks:fmt out
execute if score #pt sacks.calc matches 1.. run function sacks:ui/part/page_status/nether with storage sacks:arg
execute if score #pt sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored here yet. Pick up any of these and it goes into the sack.","color":"gray"},"width":300}
data modify storage sacks:arg empty set value []
scoreboard players set #empty sacks.calc 0
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
execute if score @s sack.basalt matches 1.. run function sacks:ui/row {i:95}
execute unless score @s sack.basalt matches 1.. run data modify storage sacks:arg empty append value {"text":"\nBasalt","color":"gray"}
execute unless score @s sack.basalt matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.blackstone matches 1.. run function sacks:ui/row {i:96}
execute unless score @s sack.blackstone matches 1.. run data modify storage sacks:arg empty append value {"text":"\nBlackstone","color":"gray"}
execute unless score @s sack.blackstone matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.soul_sand matches 1.. run function sacks:ui/row {i:97}
execute unless score @s sack.soul_sand matches 1.. run data modify storage sacks:arg empty append value {"text":"\nSoul Sand","color":"gray"}
execute unless score @s sack.soul_sand matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.soul_soil matches 1.. run function sacks:ui/row {i:98}
execute unless score @s sack.soul_soil matches 1.. run data modify storage sacks:arg empty append value {"text":"\nSoul Soil","color":"gray"}
execute unless score @s sack.soul_soil matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.quartz matches 1.. run function sacks:ui/row {i:99}
execute unless score @s sack.quartz matches 1.. run data modify storage sacks:arg empty append value {"text":"\nNether Quartz","color":"gray"}
execute unless score @s sack.quartz matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.glowstone_dust matches 1.. run function sacks:ui/row {i:100}
execute unless score @s sack.glowstone_dust matches 1.. run data modify storage sacks:arg empty append value {"text":"\nGlowstone Dust","color":"gray"}
execute unless score @s sack.glowstone_dust matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.magma_cream matches 1.. run function sacks:ui/row {i:101}
execute unless score @s sack.magma_cream matches 1.. run data modify storage sacks:arg empty append value {"text":"\nMagma Cream","color":"gray"}
execute unless score @s sack.magma_cream matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.blaze_rod matches 1.. run function sacks:ui/row {i:102}
execute unless score @s sack.blaze_rod matches 1.. run data modify storage sacks:arg empty append value {"text":"\nBlaze Rod","color":"gray"}
execute unless score @s sack.blaze_rod matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.nether_wart matches 1.. run function sacks:ui/row {i:103}
execute unless score @s sack.nether_wart matches 1.. run data modify storage sacks:arg empty append value {"text":"\nNether Wart","color":"gray"}
execute unless score @s sack.nether_wart matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.crimson_stem matches 1.. run function sacks:ui/row {i:104}
execute unless score @s sack.crimson_stem matches 1.. run data modify storage sacks:arg empty append value {"text":"\nCrimson Stem","color":"gray"}
execute unless score @s sack.crimson_stem matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.warped_stem matches 1.. run function sacks:ui/row {i:105}
execute unless score @s sack.warped_stem matches 1.. run data modify storage sacks:arg empty append value {"text":"\nWarped Stem","color":"gray"}
execute unless score @s sack.warped_stem matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.crying_obsidian matches 1.. run function sacks:ui/row {i:106}
execute unless score @s sack.crying_obsidian matches 1.. run data modify storage sacks:arg empty append value {"text":"\nCrying Obsidian","color":"gray"}
execute unless score @s sack.crying_obsidian matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.end_stone matches 1.. run function sacks:ui/row {i:107}
execute unless score @s sack.end_stone matches 1.. run data modify storage sacks:arg empty append value {"text":"\nEnd Stone","color":"gray"}
execute unless score @s sack.end_stone matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.chorus_fruit matches 1.. run function sacks:ui/row {i:108}
execute unless score @s sack.chorus_fruit matches 1.. run data modify storage sacks:arg empty append value {"text":"\nChorus Fruit","color":"gray"}
execute unless score @s sack.chorus_fruit matches 1.. run scoreboard players add #empty sacks.calc 1
execute store result storage sacks:arg e int 1 run scoreboard players get #empty sacks.calc
execute if score #empty sacks.calc matches 1.. run function sacks:ui/part/page_empty/nether with storage sacks:arg
data modify storage sacks:view d.actions append value {"label":{"text":"‹ All pages","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
