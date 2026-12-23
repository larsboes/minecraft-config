# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: R","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.activator_rail matches 1.. run function sacks:ui/row {i:110}
execute if score @s sack.activator_rail matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_raft matches 1.. run function sacks:ui/row {i:1089}
execute if score @s sack.bamboo_raft matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_chest_raft matches 1.. run function sacks:ui/row {i:300}
execute if score @s sack.bamboo_chest_raft matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blaze_rod matches 1.. run function sacks:ui/row {i:102}
execute if score @s sack.blaze_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raw_copper_block matches 1.. run function sacks:ui/row {i:1092}
execute if score @s sack.raw_copper_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raw_gold_block matches 1.. run function sacks:ui/row {i:1093}
execute if score @s sack.raw_gold_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raw_iron_block matches 1.. run function sacks:ui/row {i:1094}
execute if score @s sack.raw_iron_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.redstone_block matches 1.. run function sacks:ui/row {i:1096}
execute if score @s sack.redstone_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.resin_block matches 1.. run function sacks:ui/row {i:1102}
execute if score @s sack.resin_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.breeze_rod matches 1.. run function sacks:ui/row {i:196}
execute if score @s sack.breeze_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_red_sandstone matches 1.. run function sacks:ui/row {i:310}
execute if score @s sack.chiseled_red_sandstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_resin_bricks matches 1.. run function sacks:ui/row {i:311}
execute if score @s sack.chiseled_resin_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cooked_rabbit matches 1.. run function sacks:ui/row {i:415}
execute if score @s sack.cooked_rabbit matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_roots matches 1.. run function sacks:ui/row {i:1111}
execute if score @s sack.crimson_roots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cut_red_sandstone matches 1.. run function sacks:ui/row {i:474}
execute if score @s sack.cut_red_sandstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cut_red_sandstone_slab matches 1.. run function sacks:ui/row {i:475}
execute if score @s sack.cut_red_sandstone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_redstone_ore matches 1.. run function sacks:ui/row {i:513}
execute if score @s sack.deepslate_redstone_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.detector_rail matches 1.. run function sacks:ui/row {i:520}
execute if score @s sack.detector_rail matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.end_rod matches 1.. run function sacks:ui/row {i:586}
execute if score @s sack.end_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_lightning_rod matches 1.. run function sacks:ui/row {i:609}
execute if score @s sack.exposed_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.firework_rocket matches 1.. run function sacks:ui/row {i:644}
execute if score @s sack.firework_rocket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.fishing_rod matches 1.. run function sacks:ui/row {i:646}
execute if score @s sack.fishing_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.hanging_roots matches 1.. run function sacks:ui/row {i:714}
execute if score @s sack.hanging_roots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lightning_rod matches 1.. run function sacks:ui/row {i:820}
execute if score @s sack.lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_roots matches 1.. run function sacks:ui/row {i:1112}
execute if score @s sack.mangrove_roots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.muddy_mangrove_roots matches 1.. run function sacks:ui/row {i:863}
execute if score @s sack.muddy_mangrove_roots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_lightning_rod matches 1.. run function sacks:ui/row {i:952}
execute if score @s sack.oxidized_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.powered_rail matches 1.. run function sacks:ui/row {i:1049}
execute if score @s sack.powered_rail matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.rabbit_hide matches 1.. run function sacks:ui/row {i:94}
execute if score @s sack.rabbit_hide matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.rabbit_stew matches 1.. run function sacks:ui/row {i:1088}
execute if score @s sack.rabbit_stew matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.rabbit_foot matches 1.. run function sacks:ui/row {i:1087}
execute if score @s sack.rabbit_foot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.rail matches 1.. run function sacks:ui/row {i:1090}
execute if score @s sack.rail matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.beef matches 1.. run function sacks:ui/row {i:164}
execute if score @s sack.beef matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chicken matches 1.. run function sacks:ui/row {i:301}
execute if score @s sack.chicken matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cod matches 1.. run function sacks:ui/row {i:340}
execute if score @s sack.cod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raw_copper matches 1.. run function sacks:ui/row {i:18}
execute if score @s sack.raw_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raw_gold matches 1.. run function sacks:ui/row {i:17}
execute if score @s sack.raw_gold matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raw_iron matches 1.. run function sacks:ui/row {i:16}
execute if score @s sack.raw_iron matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mutton matches 1.. run function sacks:ui/row {i:892}
execute if score @s sack.mutton matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.porkchop matches 1.. run function sacks:ui/row {i:1045}
execute if score @s sack.porkchop matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.rabbit matches 1.. run function sacks:ui/row {i:1086}
execute if score @s sack.rabbit matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.salmon matches 1.. run function sacks:ui/row {i:1116}
execute if score @s sack.salmon matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.recovery_compass matches 1.. run function sacks:ui/row {i:1095}
execute if score @s sack.recovery_compass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_banner matches 1.. run function sacks:ui/row {i:142}
execute if score @s sack.red_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_bed matches 1.. run function sacks:ui/row {i:160}
execute if score @s sack.red_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_bundle matches 1.. run function sacks:ui/row {i:222}
execute if score @s sack.red_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_candle matches 1.. run function sacks:ui/row {i:261}
execute if score @s sack.red_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_carpet matches 1.. run function sacks:ui/row {i:277}
execute if score @s sack.red_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_concrete matches 1.. run function sacks:ui/row {i:358}
execute if score @s sack.red_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_concrete_powder matches 1.. run function sacks:ui/row {i:374}
execute if score @s sack.red_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_concrete_slab matches 1.. run function sacks:ui/row {i:390}
execute if score @s sack.red_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_concrete_stairs matches 1.. run function sacks:ui/row {i:406}
execute if score @s sack.red_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_cushion matches 1.. run function sacks:ui/row {i:468}
execute if score @s sack.red_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_dye matches 1.. run function sacks:ui/row {i:573}
execute if score @s sack.red_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_glazed_terracotta matches 1.. run function sacks:ui/row {i:679}
execute if score @s sack.red_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_harness matches 1.. run function sacks:ui/row {i:740}
execute if score @s sack.red_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_mushroom matches 1.. run function sacks:ui/row {i:865}
execute if score @s sack.red_mushroom matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_mushroom_block matches 1.. run function sacks:ui/row {i:867}
execute if score @s sack.red_mushroom_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_nether_brick_slab matches 1.. run function sacks:ui/row {i:899}
execute if score @s sack.red_nether_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_nether_brick_stairs matches 1.. run function sacks:ui/row {i:901}
execute if score @s sack.red_nether_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_nether_brick_wall matches 1.. run function sacks:ui/row {i:903}
execute if score @s sack.red_nether_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_nether_bricks matches 1.. run function sacks:ui/row {i:905}
execute if score @s sack.red_nether_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_poplar_leaves matches 1.. run function sacks:ui/row {i:1029}
execute if score @s sack.red_poplar_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_sand matches 1.. run function sacks:ui/row {i:39}
execute if score @s sack.red_sand matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_sandstone matches 1.. run function sacks:ui/row {i:11}
execute if score @s sack.red_sandstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_sandstone_slab matches 1.. run function sacks:ui/row {i:1118}
execute if score @s sack.red_sandstone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_sandstone_stairs matches 1.. run function sacks:ui/row {i:1120}
execute if score @s sack.red_sandstone_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_sandstone_wall matches 1.. run function sacks:ui/row {i:1122}
execute if score @s sack.red_sandstone_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_shrub matches 1.. run function sacks:ui/row {i:1156}
execute if score @s sack.red_shrub matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_stained_glass matches 1.. run function sacks:ui/row {i:1231}
execute if score @s sack.red_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_stained_glass_pane matches 1.. run function sacks:ui/row {i:1247}
execute if score @s sack.red_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_terracotta matches 1.. run function sacks:ui/row {i:1315}
execute if score @s sack.red_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_tulip matches 1.. run function sacks:ui/row {i:1357}
execute if score @s sack.red_tulip matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_wool matches 1.. run function sacks:ui/row {i:1492}
execute if score @s sack.red_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_wool_slab matches 1.. run function sacks:ui/row {i:1508}
execute if score @s sack.red_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_wool_stairs matches 1.. run function sacks:ui/row {i:1524}
execute if score @s sack.red_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.redstone matches 1.. run function sacks:ui/row {i:19}
execute if score @s sack.redstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.comparator matches 1.. run function sacks:ui/row {i:342}
execute if score @s sack.comparator matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.redstone_lamp matches 1.. run function sacks:ui/row {i:1097}
execute if score @s sack.redstone_lamp matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.redstone_ore matches 1.. run function sacks:ui/row {i:1098}
execute if score @s sack.redstone_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.repeater matches 1.. run function sacks:ui/row {i:1100}
execute if score @s sack.repeater matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.redstone_torch matches 1.. run function sacks:ui/row {i:1099}
execute if score @s sack.redstone_torch matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.repeating_command_block matches 1.. run function sacks:ui/row {i:1101}
execute if score @s sack.repeating_command_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.resin_brick matches 1.. run function sacks:ui/row {i:1103}
execute if score @s sack.resin_brick matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.resin_brick_slab matches 1.. run function sacks:ui/row {i:1104}
execute if score @s sack.resin_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.resin_brick_stairs matches 1.. run function sacks:ui/row {i:1105}
execute if score @s sack.resin_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.resin_brick_wall matches 1.. run function sacks:ui/row {i:1106}
execute if score @s sack.resin_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.resin_bricks matches 1.. run function sacks:ui/row {i:1107}
execute if score @s sack.resin_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.resin_clump matches 1.. run function sacks:ui/row {i:1108}
execute if score @s sack.resin_clump matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.respawn_anchor matches 1.. run function sacks:ui/row {i:1109}
execute if score @s sack.respawn_anchor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.rooted_dirt matches 1.. run function sacks:ui/row {i:35}
execute if score @s sack.rooted_dirt matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.rose_bush matches 1.. run function sacks:ui/row {i:1114}
execute if score @s sack.rose_bush matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.rotten_flesh matches 1.. run function sacks:ui/row {i:81}
execute if score @s sack.rotten_flesh matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_red_sandstone matches 1.. run function sacks:ui/row {i:1196}
execute if score @s sack.smooth_red_sandstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_red_sandstone_slab matches 1.. run function sacks:ui/row {i:1197}
execute if score @s sack.smooth_red_sandstone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_red_sandstone_stairs matches 1.. run function sacks:ui/row {i:1198}
execute if score @s sack.smooth_red_sandstone_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warm_ocean_ruins_map matches 1.. run function sacks:ui/row {i:1367}
execute if score @s sack.warm_ocean_ruins_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_roots matches 1.. run function sacks:ui/row {i:1113}
execute if score @s sack.warped_roots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_lightning_rod matches 1.. run function sacks:ui/row {i:1398}
execute if score @s sack.waxed_exposed_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_lightning_rod matches 1.. run function sacks:ui/row {i:1399}
execute if score @s sack.waxed_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_lightning_rod matches 1.. run function sacks:ui/row {i:1414}
execute if score @s sack.waxed_oxidized_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_lightning_rod matches 1.. run function sacks:ui/row {i:1429}
execute if score @s sack.waxed_weathered_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_lightning_rod matches 1.. run function sacks:ui/row {i:1445}
execute if score @s sack.weathered_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wither_rose matches 1.. run function sacks:ui/row {i:1451}
execute if score @s sack.wither_rose matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with R.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
