# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 11
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/diamond"},{"text":" Ores & Gems","color":"aqua"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players set #pt sacks.calc 0
scoreboard players operation #pt sacks.calc += @s sack.coal
scoreboard players operation #pt sacks.calc += @s sack.raw_iron
scoreboard players operation #pt sacks.calc += @s sack.raw_gold
scoreboard players operation #pt sacks.calc += @s sack.raw_copper
scoreboard players operation #pt sacks.calc += @s sack.redstone
scoreboard players operation #pt sacks.calc += @s sack.lapis_lazuli
scoreboard players operation #pt sacks.calc += @s sack.diamond
scoreboard players operation #pt sacks.calc += @s sack.emerald
scoreboard players operation #pt sacks.calc += @s sack.amethyst_shard
scoreboard players operation #pt sacks.calc += @s sack.iron_nugget
scoreboard players operation #pt sacks.calc += @s sack.gold_nugget
scoreboard players operation #v sacks.calc = #pt sacks.calc
function sacks:fmt
data modify storage sacks:arg total set from storage sacks:fmt out
scoreboard players operation #v sacks.calc = @s sack.cap
function sacks:fmt
data modify storage sacks:arg cap set from storage sacks:fmt out
execute if score #pt sacks.calc matches 1.. run function sacks:ui/part/page_status/ores with storage sacks:arg
execute if score #pt sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored here yet. Pick up any of these and it goes into the sack.","color":"gray"},"width":300}
data modify storage sacks:arg empty set value []
scoreboard players set #empty sacks.calc 0
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
execute if score @s sack.coal matches 1.. run function sacks:ui/row {i:15}
execute unless score @s sack.coal matches 1.. run data modify storage sacks:arg empty append value {"text":"\nCoal","color":"gray"}
execute unless score @s sack.coal matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.raw_iron matches 1.. run function sacks:ui/row {i:16}
execute unless score @s sack.raw_iron matches 1.. run data modify storage sacks:arg empty append value {"text":"\nRaw Iron","color":"gray"}
execute unless score @s sack.raw_iron matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.raw_gold matches 1.. run function sacks:ui/row {i:17}
execute unless score @s sack.raw_gold matches 1.. run data modify storage sacks:arg empty append value {"text":"\nRaw Gold","color":"gray"}
execute unless score @s sack.raw_gold matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.raw_copper matches 1.. run function sacks:ui/row {i:18}
execute unless score @s sack.raw_copper matches 1.. run data modify storage sacks:arg empty append value {"text":"\nRaw Copper","color":"gray"}
execute unless score @s sack.raw_copper matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.redstone matches 1.. run function sacks:ui/row {i:19}
execute unless score @s sack.redstone matches 1.. run data modify storage sacks:arg empty append value {"text":"\nRedstone","color":"gray"}
execute unless score @s sack.redstone matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.lapis_lazuli matches 1.. run function sacks:ui/row {i:20}
execute unless score @s sack.lapis_lazuli matches 1.. run data modify storage sacks:arg empty append value {"text":"\nLapis Lazuli","color":"gray"}
execute unless score @s sack.lapis_lazuli matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.diamond matches 1.. run function sacks:ui/row {i:21}
execute unless score @s sack.diamond matches 1.. run data modify storage sacks:arg empty append value {"text":"\nDiamond","color":"gray"}
execute unless score @s sack.diamond matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.emerald matches 1.. run function sacks:ui/row {i:22}
execute unless score @s sack.emerald matches 1.. run data modify storage sacks:arg empty append value {"text":"\nEmerald","color":"gray"}
execute unless score @s sack.emerald matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.amethyst_shard matches 1.. run function sacks:ui/row {i:23}
execute unless score @s sack.amethyst_shard matches 1.. run data modify storage sacks:arg empty append value {"text":"\nAmethyst Shard","color":"gray"}
execute unless score @s sack.amethyst_shard matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.iron_nugget matches 1.. run function sacks:ui/row {i:24}
execute unless score @s sack.iron_nugget matches 1.. run data modify storage sacks:arg empty append value {"text":"\nIron Nugget","color":"gray"}
execute unless score @s sack.iron_nugget matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.gold_nugget matches 1.. run function sacks:ui/row {i:25}
execute unless score @s sack.gold_nugget matches 1.. run data modify storage sacks:arg empty append value {"text":"\nGold Nugget","color":"gray"}
execute unless score @s sack.gold_nugget matches 1.. run scoreboard players add #empty sacks.calc 1
execute store result storage sacks:arg e int 1 run scoreboard players get #empty sacks.calc
execute if score #empty sacks.calc matches 1.. run function sacks:ui/part/page_empty/ores with storage sacks:arg
data modify storage sacks:view d.actions append value {"label":{"text":"‹ All pages","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
