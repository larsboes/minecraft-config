# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 30
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"block/barrel_side"},{"text":" Capacity","color":"gold"}],"columns":1,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"How much of each material the sack holds. Every tier holds four times more.","color":"gray"},"width":300}
execute store result storage sacks:arg tier int 1 run scoreboard players get @s sack.tier
scoreboard players operation #v sacks.calc = @s sack.cap
function sacks:fmt
data modify storage sacks:arg cap set from storage sacks:fmt out
execute if score @s sack.tier matches 11.. run function sacks:ui/part/cap_max with storage sacks:arg
execute if score @s sack.tier matches 11.. run data modify storage sacks:view d.actions append value {"label":{"text":"‹ Upgrades","color":"aqua"},"width":300,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 2"}}
execute if score @s sack.tier matches 11.. run return run function sacks:ui/show with storage sacks:view
scoreboard players operation #t sacks.calc = @s sack.tier
scoreboard players add #t sacks.calc 1
execute store result storage sacks:arg next int 1 run scoreboard players get #t sacks.calc
scoreboard players operation #n sacks.calc = @s sack.cap
scoreboard players operation #n sacks.calc *= #factor sacks.calc
scoreboard players operation #v sacks.calc = #n sacks.calc
function sacks:fmt
data modify storage sacks:arg ncap set from storage sacks:fmt out
function sacks:ui/part/cap_next with storage sacks:arg
execute store result score #ok sacks.calc run function sacks:check/capacity
execute if score @s sack.tier matches 1 run function sacks:ui/part/cost/tier2/0 with storage sacks:arg
execute if score @s sack.tier matches 1 run function sacks:ui/part/cost/tier2/1 with storage sacks:arg
execute if score @s sack.tier matches 2.. run function sacks:ui/part/cost/tier3/0 with storage sacks:arg
execute if score @s sack.tier matches 2.. run function sacks:ui/part/cost/tier3/1 with storage sacks:arg
execute if score @s sack.tier matches 2.. run function sacks:ui/part/cost/tier3/2 with storage sacks:arg
execute if score #ok sacks.calc matches 1 run function sacks:ui/part/cap_buy_ready with storage sacks:arg
execute if score #ok sacks.calc matches 0 run function sacks:ui/part/cap_buy_short with storage sacks:arg
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Upgrades","color":"aqua"},"width":300,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 2"}}
function sacks:ui/show with storage sacks:view
