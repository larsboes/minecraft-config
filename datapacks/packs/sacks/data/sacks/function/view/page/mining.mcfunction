# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 10
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"block/cobblestone"},{"text":" Mining","color":"gray"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players set #pt sacks.calc 0
scoreboard players operation #pt sacks.calc += @s sack.cobblestone
scoreboard players operation #pt sacks.calc += @s sack.cobbled_deepslate
scoreboard players operation #pt sacks.calc += @s sack.stone
scoreboard players operation #pt sacks.calc += @s sack.deepslate
scoreboard players operation #pt sacks.calc += @s sack.andesite
scoreboard players operation #pt sacks.calc += @s sack.diorite
scoreboard players operation #pt sacks.calc += @s sack.granite
scoreboard players operation #pt sacks.calc += @s sack.tuff
scoreboard players operation #pt sacks.calc += @s sack.calcite
scoreboard players operation #pt sacks.calc += @s sack.dripstone_block
scoreboard players operation #pt sacks.calc += @s sack.sandstone
scoreboard players operation #pt sacks.calc += @s sack.red_sandstone
scoreboard players operation #pt sacks.calc += @s sack.terracotta
scoreboard players operation #pt sacks.calc += @s sack.obsidian
scoreboard players operation #pt sacks.calc += @s sack.netherrack
scoreboard players operation #v sacks.calc = #pt sacks.calc
function sacks:fmt
data modify storage sacks:arg total set from storage sacks:fmt out
scoreboard players operation #v sacks.calc = @s sack.cap
function sacks:fmt
data modify storage sacks:arg cap set from storage sacks:fmt out
execute if score #pt sacks.calc matches 1.. run function sacks:ui/part/page_status/mining with storage sacks:arg
execute if score #pt sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored here yet. Pick up any of these and it goes into the sack.","color":"gray"},"width":300}
data modify storage sacks:arg empty set value []
scoreboard players set #empty sacks.calc 0
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
execute if score @s sack.cobblestone matches 1.. run function sacks:ui/row {i:0}
execute unless score @s sack.cobblestone matches 1.. run data modify storage sacks:arg empty append value {"text":"\nCobblestone","color":"gray"}
execute unless score @s sack.cobblestone matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.cobbled_deepslate matches 1.. run function sacks:ui/row {i:1}
execute unless score @s sack.cobbled_deepslate matches 1.. run data modify storage sacks:arg empty append value {"text":"\nCobbled Deepslate","color":"gray"}
execute unless score @s sack.cobbled_deepslate matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.stone matches 1.. run function sacks:ui/row {i:2}
execute unless score @s sack.stone matches 1.. run data modify storage sacks:arg empty append value {"text":"\nStone","color":"gray"}
execute unless score @s sack.stone matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.deepslate matches 1.. run function sacks:ui/row {i:3}
execute unless score @s sack.deepslate matches 1.. run data modify storage sacks:arg empty append value {"text":"\nDeepslate","color":"gray"}
execute unless score @s sack.deepslate matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.andesite matches 1.. run function sacks:ui/row {i:4}
execute unless score @s sack.andesite matches 1.. run data modify storage sacks:arg empty append value {"text":"\nAndesite","color":"gray"}
execute unless score @s sack.andesite matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.diorite matches 1.. run function sacks:ui/row {i:5}
execute unless score @s sack.diorite matches 1.. run data modify storage sacks:arg empty append value {"text":"\nDiorite","color":"gray"}
execute unless score @s sack.diorite matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.granite matches 1.. run function sacks:ui/row {i:6}
execute unless score @s sack.granite matches 1.. run data modify storage sacks:arg empty append value {"text":"\nGranite","color":"gray"}
execute unless score @s sack.granite matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.tuff matches 1.. run function sacks:ui/row {i:7}
execute unless score @s sack.tuff matches 1.. run data modify storage sacks:arg empty append value {"text":"\nTuff","color":"gray"}
execute unless score @s sack.tuff matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.calcite matches 1.. run function sacks:ui/row {i:8}
execute unless score @s sack.calcite matches 1.. run data modify storage sacks:arg empty append value {"text":"\nCalcite","color":"gray"}
execute unless score @s sack.calcite matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.dripstone_block matches 1.. run function sacks:ui/row {i:9}
execute unless score @s sack.dripstone_block matches 1.. run data modify storage sacks:arg empty append value {"text":"\nDripstone","color":"gray"}
execute unless score @s sack.dripstone_block matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.sandstone matches 1.. run function sacks:ui/row {i:10}
execute unless score @s sack.sandstone matches 1.. run data modify storage sacks:arg empty append value {"text":"\nSandstone","color":"gray"}
execute unless score @s sack.sandstone matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.red_sandstone matches 1.. run function sacks:ui/row {i:11}
execute unless score @s sack.red_sandstone matches 1.. run data modify storage sacks:arg empty append value {"text":"\nRed Sandstone","color":"gray"}
execute unless score @s sack.red_sandstone matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.terracotta matches 1.. run function sacks:ui/row {i:12}
execute unless score @s sack.terracotta matches 1.. run data modify storage sacks:arg empty append value {"text":"\nTerracotta","color":"gray"}
execute unless score @s sack.terracotta matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.obsidian matches 1.. run function sacks:ui/row {i:13}
execute unless score @s sack.obsidian matches 1.. run data modify storage sacks:arg empty append value {"text":"\nObsidian","color":"gray"}
execute unless score @s sack.obsidian matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.netherrack matches 1.. run function sacks:ui/row {i:14}
execute unless score @s sack.netherrack matches 1.. run data modify storage sacks:arg empty append value {"text":"\nNetherrack","color":"gray"}
execute unless score @s sack.netherrack matches 1.. run scoreboard players add #empty sacks.calc 1
execute store result storage sacks:arg e int 1 run scoreboard players get #empty sacks.calc
execute if score #empty sacks.calc matches 1.. run function sacks:ui/part/page_empty/mining with storage sacks:arg
data modify storage sacks:view d.actions append value {"label":{"text":"‹ All pages","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
