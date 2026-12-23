# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 66
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/redstone"},{"text":" Redstone & Rails","color":"red"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players set #pt sacks.calc 0
scoreboard players operation #pt sacks.calc += @s sack.activator_rail
scoreboard players operation #pt sacks.calc += @s sack.chest_minecart
scoreboard players operation #pt sacks.calc += @s sack.comparator
scoreboard players operation #pt sacks.calc += @s sack.crafter
scoreboard players operation #pt sacks.calc += @s sack.daylight_detector
scoreboard players operation #pt sacks.calc += @s sack.detector_rail
scoreboard players operation #pt sacks.calc += @s sack.dispenser
scoreboard players operation #pt sacks.calc += @s sack.dropper
scoreboard players operation #pt sacks.calc += @s sack.exposed_lightning_rod
scoreboard players operation #pt sacks.calc += @s sack.furnace_minecart
scoreboard players operation #pt sacks.calc += @s sack.heavy_weighted_pressure_plate
scoreboard players operation #pt sacks.calc += @s sack.honey_block
scoreboard players operation #pt sacks.calc += @s sack.hopper
scoreboard players operation #pt sacks.calc += @s sack.hopper_minecart
scoreboard players operation #pt sacks.calc += @s sack.lever
scoreboard players operation #pt sacks.calc += @s sack.light_weighted_pressure_plate
scoreboard players operation #pt sacks.calc += @s sack.lightning_rod
scoreboard players operation #pt sacks.calc += @s sack.minecart
scoreboard players operation #pt sacks.calc += @s sack.note_block
scoreboard players operation #pt sacks.calc += @s sack.observer
scoreboard players operation #pt sacks.calc += @s sack.oxidized_lightning_rod
scoreboard players operation #pt sacks.calc += @s sack.piston
scoreboard players operation #pt sacks.calc += @s sack.powered_rail
scoreboard players operation #pt sacks.calc += @s sack.rail
scoreboard players operation #pt sacks.calc += @s sack.repeater
scoreboard players operation #pt sacks.calc += @s sack.slime_block
scoreboard players operation #pt sacks.calc += @s sack.sticky_piston
scoreboard players operation #pt sacks.calc += @s sack.target
scoreboard players operation #pt sacks.calc += @s sack.tnt
scoreboard players operation #pt sacks.calc += @s sack.tnt_minecart
scoreboard players operation #pt sacks.calc += @s sack.trapped_chest
scoreboard players operation #pt sacks.calc += @s sack.tripwire_hook
scoreboard players operation #pt sacks.calc += @s sack.waxed_exposed_lightning_rod
scoreboard players operation #pt sacks.calc += @s sack.waxed_lightning_rod
scoreboard players operation #pt sacks.calc += @s sack.waxed_oxidized_lightning_rod
scoreboard players operation #pt sacks.calc += @s sack.waxed_weathered_lightning_rod
scoreboard players operation #pt sacks.calc += @s sack.weathered_lightning_rod
scoreboard players operation #v sacks.calc = #pt sacks.calc
function sacks:fmt
data modify storage sacks:arg total set from storage sacks:fmt out
execute if score #pt sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored here yet. Store everything or Import fills it.","color":"gray"},"width":300}
execute if score #pt sacks.calc matches 1.. run function sacks:ui/part/vault_group_status/v_redstone with storage sacks:arg
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
execute if score @s sack.activator_rail matches 1.. run function sacks:ui/row {i:110}
execute if score @s sack.chest_minecart matches 1.. run function sacks:ui/row {i:304}
execute if score @s sack.comparator matches 1.. run function sacks:ui/row {i:349}
execute if score @s sack.crafter matches 1.. run function sacks:ui/row {i:456}
execute if score @s sack.daylight_detector matches 1.. run function sacks:ui/row {i:491}
execute if score @s sack.detector_rail matches 1.. run function sacks:ui/row {i:527}
execute if score @s sack.dispenser matches 1.. run function sacks:ui/row {i:546}
execute if score @s sack.dropper matches 1.. run function sacks:ui/row {i:565}
execute if score @s sack.exposed_lightning_rod matches 1.. run function sacks:ui/row {i:616}
execute if score @s sack.furnace_minecart matches 1.. run function sacks:ui/row {i:668}
execute if score @s sack.heavy_weighted_pressure_plate matches 1.. run function sacks:ui/row {i:755}
execute if score @s sack.honey_block matches 1.. run function sacks:ui/row {i:756}
execute if score @s sack.hopper matches 1.. run function sacks:ui/row {i:760}
execute if score @s sack.hopper_minecart matches 1.. run function sacks:ui/row {i:761}
execute if score @s sack.lever matches 1.. run function sacks:ui/row {i:828}
execute if score @s sack.light_weighted_pressure_plate matches 1.. run function sacks:ui/row {i:829}
execute if score @s sack.lightning_rod matches 1.. run function sacks:ui/row {i:830}
execute if score @s sack.minecart matches 1.. run function sacks:ui/row {i:853}
execute if score @s sack.note_block matches 1.. run function sacks:ui/row {i:938}
execute if score @s sack.observer matches 1.. run function sacks:ui/row {i:941}
execute if score @s sack.oxidized_lightning_rod matches 1.. run function sacks:ui/row {i:963}
execute if score @s sack.piston matches 1.. run function sacks:ui/row {i:980}
execute if score @s sack.powered_rail matches 1.. run function sacks:ui/row {i:1072}
execute if score @s sack.rail matches 1.. run function sacks:ui/row {i:1113}
execute if score @s sack.repeater matches 1.. run function sacks:ui/row {i:1123}
execute if score @s sack.slime_block matches 1.. run function sacks:ui/row {i:1210}
execute if score @s sack.sticky_piston matches 1.. run function sacks:ui/row {i:1291}
execute if score @s sack.target matches 1.. run function sacks:ui/row {i:1328}
execute if score @s sack.tnt matches 1.. run function sacks:ui/row {i:1348}
execute if score @s sack.tnt_minecart matches 1.. run function sacks:ui/row {i:1349}
execute if score @s sack.trapped_chest matches 1.. run function sacks:ui/row {i:1366}
execute if score @s sack.tripwire_hook matches 1.. run function sacks:ui/row {i:1369}
execute if score @s sack.waxed_exposed_lightning_rod matches 1.. run function sacks:ui/row {i:1425}
execute if score @s sack.waxed_lightning_rod matches 1.. run function sacks:ui/row {i:1426}
execute if score @s sack.waxed_oxidized_lightning_rod matches 1.. run function sacks:ui/row {i:1441}
execute if score @s sack.waxed_weathered_lightning_rod matches 1.. run function sacks:ui/row {i:1456}
execute if score @s sack.weathered_lightning_rod matches 1.. run function sacks:ui/row {i:1472}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Vault","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 4"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
