# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 12
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/iron_ingot"},{"text":" Smelted","color":"gold"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players set #pt sacks.calc 0
scoreboard players operation #pt sacks.calc += @s sack.iron_ingot
scoreboard players operation #pt sacks.calc += @s sack.gold_ingot
scoreboard players operation #pt sacks.calc += @s sack.copper_ingot
scoreboard players operation #pt sacks.calc += @s sack.glass
scoreboard players operation #pt sacks.calc += @s sack.smooth_stone
scoreboard players operation #pt sacks.calc += @s sack.brick
scoreboard players operation #pt sacks.calc += @s sack.charcoal
scoreboard players operation #v sacks.calc = #pt sacks.calc
function sacks:fmt
data modify storage sacks:arg total set from storage sacks:fmt out
scoreboard players operation #v sacks.calc = @s sack.cap
function sacks:fmt
data modify storage sacks:arg cap set from storage sacks:fmt out
execute if score #pt sacks.calc matches 1.. run function sacks:ui/part/page_status/smelted with storage sacks:arg
execute if score #pt sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored here yet. Pick up any of these and it goes into the sack.","color":"gray"},"width":300}
data modify storage sacks:arg empty set value []
scoreboard players set #empty sacks.calc 0
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
execute if score @s sack.iron_ingot matches 1.. run function sacks:ui/row {i:26}
execute unless score @s sack.iron_ingot matches 1.. run data modify storage sacks:arg empty append value {"text":"\nIron Ingot","color":"gray"}
execute unless score @s sack.iron_ingot matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.gold_ingot matches 1.. run function sacks:ui/row {i:27}
execute unless score @s sack.gold_ingot matches 1.. run data modify storage sacks:arg empty append value {"text":"\nGold Ingot","color":"gray"}
execute unless score @s sack.gold_ingot matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.copper_ingot matches 1.. run function sacks:ui/row {i:28}
execute unless score @s sack.copper_ingot matches 1.. run data modify storage sacks:arg empty append value {"text":"\nCopper Ingot","color":"gray"}
execute unless score @s sack.copper_ingot matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.glass matches 1.. run function sacks:ui/row {i:29}
execute unless score @s sack.glass matches 1.. run data modify storage sacks:arg empty append value {"text":"\nGlass","color":"gray"}
execute unless score @s sack.glass matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.smooth_stone matches 1.. run function sacks:ui/row {i:30}
execute unless score @s sack.smooth_stone matches 1.. run data modify storage sacks:arg empty append value {"text":"\nSmooth Stone","color":"gray"}
execute unless score @s sack.smooth_stone matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.brick matches 1.. run function sacks:ui/row {i:31}
execute unless score @s sack.brick matches 1.. run data modify storage sacks:arg empty append value {"text":"\nBrick","color":"gray"}
execute unless score @s sack.brick matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.charcoal matches 1.. run function sacks:ui/row {i:32}
execute unless score @s sack.charcoal matches 1.. run data modify storage sacks:arg empty append value {"text":"\nCharcoal","color":"gray"}
execute unless score @s sack.charcoal matches 1.. run scoreboard players add #empty sacks.calc 1
execute store result storage sacks:arg e int 1 run scoreboard players get #empty sacks.calc
execute if score #empty sacks.calc matches 1.. run function sacks:ui/part/page_empty/smelted with storage sacks:arg
data modify storage sacks:view d.actions append value {"label":{"text":"‹ All pages","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
