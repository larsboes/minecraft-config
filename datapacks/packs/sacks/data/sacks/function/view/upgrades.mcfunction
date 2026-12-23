# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 2
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"block/barrel_side"},{"text":" Sack upgrades","color":"gold"}],"columns":1,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Pick one to see what it does and what it costs. Costs come from the sack first, then your inventory.","color":"gray"},"width":300}
execute store result storage sacks:arg tier int 1 run scoreboard players get @s sack.tier
scoreboard players operation #t sacks.calc = @s sack.tier
scoreboard players add #t sacks.calc 1
execute store result storage sacks:arg next int 1 run scoreboard players get #t sacks.calc
execute store result score #ok sacks.calc run function sacks:check/capacity
function sacks:ui/progress
execute if score @s sack.tier matches 11.. run data modify storage sacks:view d.actions append value {"label":[{"object":"atlas","sprite":"block/barrel_side"},{"text":" Capacity  ","color":"white"},{"text":"tier 11, the largest","color":"dark_green"}],"width":300,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 30"}}
execute unless score @s sack.tier matches 11.. run function sacks:ui/part/upgrades_capacity with storage sacks:arg
execute if score @s sack.u_magnet matches 1 run data modify storage sacks:view d.actions append value {"label":[{"object":"atlas","sprite":"item/ender_pearl"},{"text":" Magnet  ","color":"white"},{"text":"✔ unlocked","color":"dark_green"}],"width":300,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 31"},"tooltip":{"text":"Drops within 6 blocks fly to you. Items a player threw stay where they are.","color":"gray"}}
execute unless score @s sack.u_magnet matches 1 run function sacks:view/upgrade_row/magnet
execute if score @s sack.u_smelter matches 1 run data modify storage sacks:view d.actions append value {"label":[{"object":"atlas","sprite":"block/furnace_side"},{"text":" Smelter  ","color":"white"},{"text":"✔ unlocked","color":"dark_green"}],"width":300,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 32"},"tooltip":{"text":"Raw iron, gold and copper are banked as ingots, for 1 coal or charcoal per 8.","color":"gray"}}
execute unless score @s sack.u_smelter matches 1 run function sacks:view/upgrade_row/smelter
execute if score @s sack.u_mobs matches 1 run data modify storage sacks:view d.actions append value {"label":[{"object":"atlas","sprite":"item/bone"},{"text":" Mob Drops page  ","color":"white"},{"text":"✔ unlocked","color":"dark_green"}],"width":300,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 33"},"tooltip":{"text":"Collects bones, string, gunpowder, pearls and the other common drops.","color":"gray"}}
execute unless score @s sack.u_mobs matches 1 run function sacks:view/upgrade_row/mobs
execute if score @s sack.u_nether matches 1 run data modify storage sacks:view d.actions append value {"label":[{"object":"atlas","sprite":"item/blaze_rod"},{"text":" Nether & End page  ","color":"white"},{"text":"✔ unlocked","color":"dark_green"}],"width":300,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 34"},"tooltip":{"text":"Collects basalt, blackstone, quartz, blaze rods, end stone and more.","color":"gray"}}
execute unless score @s sack.u_nether matches 1 run function sacks:view/upgrade_row/nether
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":300,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
