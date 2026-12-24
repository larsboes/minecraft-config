# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: E","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.emerald_block matches 1.. run function sacks:ui/row {i:587}
execute if score @s sack.emerald_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_egg matches 1.. run function sacks:ui/row {i:584}
execute if score @s sack.blue_egg matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.experience_bottle matches 1.. run function sacks:ui/row {i:600}
execute if score @s sack.experience_bottle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_egg matches 1.. run function sacks:ui/row {i:585}
execute if score @s sack.brown_egg matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.closed_eyeblossom matches 1.. run function sacks:ui/row {i:336}
execute if score @s sack.closed_eyeblossom matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_emerald_ore matches 1.. run function sacks:ui/row {i:516}
execute if score @s sack.deepslate_emerald_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dragon_egg matches 1.. run function sacks:ui/row {i:560}
execute if score @s sack.dragon_egg matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.echo_shard matches 1.. run function sacks:ui/row {i:583}
execute if score @s sack.echo_shard matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.egg matches 1.. run function sacks:ui/row {i:80}
execute if score @s sack.egg matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.elytra matches 1.. run function sacks:ui/row {i:586}
execute if score @s sack.elytra matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.emerald matches 1.. run function sacks:ui/row {i:22}
execute if score @s sack.emerald matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.emerald_ore matches 1.. run function sacks:ui/row {i:588}
execute if score @s sack.emerald_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.map matches 1.. run function sacks:ui/row {i:848}
execute if score @s sack.map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.enchanted_book matches 1.. run function sacks:ui/row {i:589}
execute if score @s sack.enchanted_book matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.enchanted_golden_apple matches 1.. run function sacks:ui/row {i:590}
execute if score @s sack.enchanted_golden_apple matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.enchanting_table matches 1.. run function sacks:ui/row {i:591}
execute if score @s sack.enchanting_table matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.end_crystal matches 1.. run function sacks:ui/row {i:592}
execute if score @s sack.end_crystal matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.end_rod matches 1.. run function sacks:ui/row {i:593}
execute if score @s sack.end_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.end_stone matches 1.. run function sacks:ui/row {i:107}
execute if score @s sack.end_stone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.end_stone_brick_slab matches 1.. run function sacks:ui/row {i:594}
execute if score @s sack.end_stone_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.end_stone_brick_stairs matches 1.. run function sacks:ui/row {i:595}
execute if score @s sack.end_stone_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.end_stone_brick_wall matches 1.. run function sacks:ui/row {i:596}
execute if score @s sack.end_stone_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.end_stone_bricks matches 1.. run function sacks:ui/row {i:597}
execute if score @s sack.end_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ender_chest matches 1.. run function sacks:ui/row {i:598}
execute if score @s sack.ender_chest matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ender_pearl matches 1.. run function sacks:ui/row {i:91}
execute if score @s sack.ender_pearl matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.explorer_pottery_sherd matches 1.. run function sacks:ui/row {i:601}
execute if score @s sack.explorer_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_chiseled_copper matches 1.. run function sacks:ui/row {i:602}
execute if score @s sack.exposed_chiseled_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper matches 1.. run function sacks:ui/row {i:603}
execute if score @s sack.exposed_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_bars matches 1.. run function sacks:ui/row {i:604}
execute if score @s sack.exposed_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_bulb matches 1.. run function sacks:ui/row {i:605}
execute if score @s sack.exposed_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_chain matches 1.. run function sacks:ui/row {i:606}
execute if score @s sack.exposed_copper_chain matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_chest matches 1.. run function sacks:ui/row {i:607}
execute if score @s sack.exposed_copper_chest matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_door matches 1.. run function sacks:ui/row {i:608}
execute if score @s sack.exposed_copper_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_golem_statue matches 1.. run function sacks:ui/row {i:609}
execute if score @s sack.exposed_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_grate matches 1.. run function sacks:ui/row {i:610}
execute if score @s sack.exposed_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_lantern matches 1.. run function sacks:ui/row {i:611}
execute if score @s sack.exposed_copper_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_trapdoor matches 1.. run function sacks:ui/row {i:612}
execute if score @s sack.exposed_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_cut_copper matches 1.. run function sacks:ui/row {i:613}
execute if score @s sack.exposed_cut_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_cut_copper_slab matches 1.. run function sacks:ui/row {i:614}
execute if score @s sack.exposed_cut_copper_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_cut_copper_stairs matches 1.. run function sacks:ui/row {i:615}
execute if score @s sack.exposed_cut_copper_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_lightning_rod matches 1.. run function sacks:ui/row {i:616}
execute if score @s sack.exposed_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ender_eye matches 1.. run function sacks:ui/row {i:599}
execute if score @s sack.ender_eye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.fermented_spider_eye matches 1.. run function sacks:ui/row {i:642}
execute if score @s sack.fermented_spider_eye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.open_eyeblossom matches 1.. run function sacks:ui/row {i:946}
execute if score @s sack.open_eyeblossom matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sniffer_egg matches 1.. run function sacks:ui/row {i:1226}
execute if score @s sack.sniffer_egg matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spider_eye matches 1.. run function sacks:ui/row {i:86}
execute if score @s sack.spider_eye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.turtle_egg matches 1.. run function sacks:ui/row {i:1386}
execute if score @s sack.turtle_egg matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_chiseled_copper matches 1.. run function sacks:ui/row {i:1411}
execute if score @s sack.waxed_exposed_chiseled_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper matches 1.. run function sacks:ui/row {i:1412}
execute if score @s sack.waxed_exposed_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_bars matches 1.. run function sacks:ui/row {i:1413}
execute if score @s sack.waxed_exposed_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_bulb matches 1.. run function sacks:ui/row {i:1414}
execute if score @s sack.waxed_exposed_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_chain matches 1.. run function sacks:ui/row {i:1415}
execute if score @s sack.waxed_exposed_copper_chain matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_chest matches 1.. run function sacks:ui/row {i:1416}
execute if score @s sack.waxed_exposed_copper_chest matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_door matches 1.. run function sacks:ui/row {i:1417}
execute if score @s sack.waxed_exposed_copper_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_golem_statue matches 1.. run function sacks:ui/row {i:1418}
execute if score @s sack.waxed_exposed_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_grate matches 1.. run function sacks:ui/row {i:1419}
execute if score @s sack.waxed_exposed_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_lantern matches 1.. run function sacks:ui/row {i:1420}
execute if score @s sack.waxed_exposed_copper_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_trapdoor matches 1.. run function sacks:ui/row {i:1421}
execute if score @s sack.waxed_exposed_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_cut_copper matches 1.. run function sacks:ui/row {i:1422}
execute if score @s sack.waxed_exposed_cut_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_cut_copper_slab matches 1.. run function sacks:ui/row {i:1423}
execute if score @s sack.waxed_exposed_cut_copper_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1424}
execute if score @s sack.waxed_exposed_cut_copper_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_lightning_rod matches 1.. run function sacks:ui/row {i:1425}
execute if score @s sack.waxed_exposed_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with E.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
