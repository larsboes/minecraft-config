# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 14
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"block/oak_log"},{"text":" Forest","color":"green"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players set #pt sacks.calc 0
scoreboard players operation #pt sacks.calc += @s sack.oak_log
scoreboard players operation #pt sacks.calc += @s sack.spruce_log
scoreboard players operation #pt sacks.calc += @s sack.birch_log
scoreboard players operation #pt sacks.calc += @s sack.jungle_log
scoreboard players operation #pt sacks.calc += @s sack.acacia_log
scoreboard players operation #pt sacks.calc += @s sack.dark_oak_log
scoreboard players operation #pt sacks.calc += @s sack.mangrove_log
scoreboard players operation #pt sacks.calc += @s sack.cherry_log
scoreboard players operation #pt sacks.calc += @s sack.pale_oak_log
scoreboard players operation #pt sacks.calc += @s sack.bamboo_block
scoreboard players operation #pt sacks.calc += @s sack.stick
scoreboard players operation #pt sacks.calc += @s sack.apple
scoreboard players operation #pt sacks.calc += @s sack.oak_sapling
scoreboard players operation #pt sacks.calc += @s sack.spruce_sapling
scoreboard players operation #pt sacks.calc += @s sack.birch_sapling
scoreboard players operation #pt sacks.calc += @s sack.jungle_sapling
scoreboard players operation #pt sacks.calc += @s sack.acacia_sapling
scoreboard players operation #pt sacks.calc += @s sack.dark_oak_sapling
scoreboard players operation #pt sacks.calc += @s sack.cherry_sapling
scoreboard players operation #pt sacks.calc += @s sack.pale_oak_sapling
scoreboard players operation #pt sacks.calc += @s sack.mangrove_propagule
scoreboard players operation #v sacks.calc = #pt sacks.calc
function sacks:fmt
data modify storage sacks:arg total set from storage sacks:fmt out
scoreboard players operation #v sacks.calc = @s sack.cap
function sacks:fmt
data modify storage sacks:arg cap set from storage sacks:fmt out
execute if score #pt sacks.calc matches 1.. run function sacks:ui/part/page_status/forest with storage sacks:arg
execute if score #pt sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored here yet. Pick up any of these and it goes into the sack.","color":"gray"},"width":300}
data modify storage sacks:arg empty set value []
scoreboard players set #empty sacks.calc 0
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
execute if score @s sack.oak_log matches 1.. run function sacks:ui/row {i:44}
execute unless score @s sack.oak_log matches 1.. run data modify storage sacks:arg empty append value {"text":"\nOak Log","color":"gray"}
execute unless score @s sack.oak_log matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.spruce_log matches 1.. run function sacks:ui/row {i:45}
execute unless score @s sack.spruce_log matches 1.. run data modify storage sacks:arg empty append value {"text":"\nSpruce Log","color":"gray"}
execute unless score @s sack.spruce_log matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.birch_log matches 1.. run function sacks:ui/row {i:46}
execute unless score @s sack.birch_log matches 1.. run data modify storage sacks:arg empty append value {"text":"\nBirch Log","color":"gray"}
execute unless score @s sack.birch_log matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.jungle_log matches 1.. run function sacks:ui/row {i:47}
execute unless score @s sack.jungle_log matches 1.. run data modify storage sacks:arg empty append value {"text":"\nJungle Log","color":"gray"}
execute unless score @s sack.jungle_log matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.acacia_log matches 1.. run function sacks:ui/row {i:48}
execute unless score @s sack.acacia_log matches 1.. run data modify storage sacks:arg empty append value {"text":"\nAcacia Log","color":"gray"}
execute unless score @s sack.acacia_log matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.dark_oak_log matches 1.. run function sacks:ui/row {i:49}
execute unless score @s sack.dark_oak_log matches 1.. run data modify storage sacks:arg empty append value {"text":"\nDark Oak Log","color":"gray"}
execute unless score @s sack.dark_oak_log matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.mangrove_log matches 1.. run function sacks:ui/row {i:50}
execute unless score @s sack.mangrove_log matches 1.. run data modify storage sacks:arg empty append value {"text":"\nMangrove Log","color":"gray"}
execute unless score @s sack.mangrove_log matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.cherry_log matches 1.. run function sacks:ui/row {i:51}
execute unless score @s sack.cherry_log matches 1.. run data modify storage sacks:arg empty append value {"text":"\nCherry Log","color":"gray"}
execute unless score @s sack.cherry_log matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.pale_oak_log matches 1.. run function sacks:ui/row {i:52}
execute unless score @s sack.pale_oak_log matches 1.. run data modify storage sacks:arg empty append value {"text":"\nPale Oak Log","color":"gray"}
execute unless score @s sack.pale_oak_log matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.bamboo_block matches 1.. run function sacks:ui/row {i:53}
execute unless score @s sack.bamboo_block matches 1.. run data modify storage sacks:arg empty append value {"text":"\nBamboo Block","color":"gray"}
execute unless score @s sack.bamboo_block matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.stick matches 1.. run function sacks:ui/row {i:54}
execute unless score @s sack.stick matches 1.. run data modify storage sacks:arg empty append value {"text":"\nStick","color":"gray"}
execute unless score @s sack.stick matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.apple matches 1.. run function sacks:ui/row {i:55}
execute unless score @s sack.apple matches 1.. run data modify storage sacks:arg empty append value {"text":"\nApple","color":"gray"}
execute unless score @s sack.apple matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.oak_sapling matches 1.. run function sacks:ui/row {i:56}
execute unless score @s sack.oak_sapling matches 1.. run data modify storage sacks:arg empty append value {"text":"\nOak Sapling","color":"gray"}
execute unless score @s sack.oak_sapling matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.spruce_sapling matches 1.. run function sacks:ui/row {i:57}
execute unless score @s sack.spruce_sapling matches 1.. run data modify storage sacks:arg empty append value {"text":"\nSpruce Sapling","color":"gray"}
execute unless score @s sack.spruce_sapling matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.birch_sapling matches 1.. run function sacks:ui/row {i:58}
execute unless score @s sack.birch_sapling matches 1.. run data modify storage sacks:arg empty append value {"text":"\nBirch Sapling","color":"gray"}
execute unless score @s sack.birch_sapling matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.jungle_sapling matches 1.. run function sacks:ui/row {i:59}
execute unless score @s sack.jungle_sapling matches 1.. run data modify storage sacks:arg empty append value {"text":"\nJungle Sapling","color":"gray"}
execute unless score @s sack.jungle_sapling matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.acacia_sapling matches 1.. run function sacks:ui/row {i:60}
execute unless score @s sack.acacia_sapling matches 1.. run data modify storage sacks:arg empty append value {"text":"\nAcacia Sapling","color":"gray"}
execute unless score @s sack.acacia_sapling matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.dark_oak_sapling matches 1.. run function sacks:ui/row {i:61}
execute unless score @s sack.dark_oak_sapling matches 1.. run data modify storage sacks:arg empty append value {"text":"\nDark Oak Sapling","color":"gray"}
execute unless score @s sack.dark_oak_sapling matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.cherry_sapling matches 1.. run function sacks:ui/row {i:62}
execute unless score @s sack.cherry_sapling matches 1.. run data modify storage sacks:arg empty append value {"text":"\nCherry Sapling","color":"gray"}
execute unless score @s sack.cherry_sapling matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.pale_oak_sapling matches 1.. run function sacks:ui/row {i:63}
execute unless score @s sack.pale_oak_sapling matches 1.. run data modify storage sacks:arg empty append value {"text":"\nPale Oak Sapling","color":"gray"}
execute unless score @s sack.pale_oak_sapling matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.mangrove_propagule matches 1.. run function sacks:ui/row {i:64}
execute unless score @s sack.mangrove_propagule matches 1.. run data modify storage sacks:arg empty append value {"text":"\nMangrove Propagule","color":"gray"}
execute unless score @s sack.mangrove_propagule matches 1.. run scoreboard players add #empty sacks.calc 1
execute store result storage sacks:arg e int 1 run scoreboard players get #empty sacks.calc
execute if score #empty sacks.calc matches 1.. run function sacks:ui/part/page_empty/forest with storage sacks:arg
data modify storage sacks:view d.actions append value {"label":{"text":"‹ All pages","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
