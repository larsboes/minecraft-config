# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: B","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.acacia_boat matches 1.. run function sacks:ui/row {i:176}
execute if score @s sack.acacia_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_chest_boat matches 1.. run function sacks:ui/row {i:295}
execute if score @s sack.acacia_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_button matches 1.. run function sacks:ui/row {i:232}
execute if score @s sack.acacia_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.azure_bluet matches 1.. run function sacks:ui/row {i:127}
execute if score @s sack.azure_bluet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.baked_potato matches 1.. run function sacks:ui/row {i:128}
execute if score @s sack.baked_potato matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo matches 1.. run function sacks:ui/row {i:78}
execute if score @s sack.bamboo matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_block matches 1.. run function sacks:ui/row {i:53}
execute if score @s sack.bamboo_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_button matches 1.. run function sacks:ui/row {i:233}
execute if score @s sack.bamboo_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_door matches 1.. run function sacks:ui/row {i:548}
execute if score @s sack.bamboo_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_fence matches 1.. run function sacks:ui/row {i:619}
execute if score @s sack.bamboo_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_fence_gate matches 1.. run function sacks:ui/row {i:631}
execute if score @s sack.bamboo_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_hanging_sign matches 1.. run function sacks:ui/row {i:723}
execute if score @s sack.bamboo_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_mosaic matches 1.. run function sacks:ui/row {i:856}
execute if score @s sack.bamboo_mosaic matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_mosaic_slab matches 1.. run function sacks:ui/row {i:857}
execute if score @s sack.bamboo_mosaic_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_mosaic_stairs matches 1.. run function sacks:ui/row {i:858}
execute if score @s sack.bamboo_mosaic_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_planks matches 1.. run function sacks:ui/row {i:985}
execute if score @s sack.bamboo_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_pressure_plate matches 1.. run function sacks:ui/row {i:1074}
execute if score @s sack.bamboo_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_raft matches 1.. run function sacks:ui/row {i:1112}
execute if score @s sack.bamboo_raft matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_chest_raft matches 1.. run function sacks:ui/row {i:305}
execute if score @s sack.bamboo_chest_raft matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_shelf matches 1.. run function sacks:ui/row {i:1163}
execute if score @s sack.bamboo_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_sign matches 1.. run function sacks:ui/row {i:1183}
execute if score @s sack.bamboo_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_slab matches 1.. run function sacks:ui/row {i:1199}
execute if score @s sack.bamboo_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_stairs matches 1.. run function sacks:ui/row {i:1278}
execute if score @s sack.bamboo_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_trapdoor matches 1.. run function sacks:ui/row {i:1355}
execute if score @s sack.bamboo_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.creeper_banner_pattern matches 1.. run function sacks:ui/row {i:459}
execute if score @s sack.creeper_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flow_banner_pattern matches 1.. run function sacks:ui/row {i:657}
execute if score @s sack.flow_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flower_banner_pattern matches 1.. run function sacks:ui/row {i:659}
execute if score @s sack.flower_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.globe_banner_pattern matches 1.. run function sacks:ui/row {i:690}
execute if score @s sack.globe_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.guster_banner_pattern matches 1.. run function sacks:ui/row {i:719}
execute if score @s sack.guster_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mojang_banner_pattern matches 1.. run function sacks:ui/row {i:855}
execute if score @s sack.mojang_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.piglin_banner_pattern matches 1.. run function sacks:ui/row {i:978}
execute if score @s sack.piglin_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.skull_banner_pattern matches 1.. run function sacks:ui/row {i:1196}
execute if score @s sack.skull_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.barrel matches 1.. run function sacks:ui/row {i:145}
execute if score @s sack.barrel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.basalt matches 1.. run function sacks:ui/row {i:95}
execute if score @s sack.basalt matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.beacon matches 1.. run function sacks:ui/row {i:146}
execute if score @s sack.beacon matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bee_nest matches 1.. run function sacks:ui/row {i:163}
execute if score @s sack.bee_nest matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.beehive matches 1.. run function sacks:ui/row {i:165}
execute if score @s sack.beehive matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.beetroot matches 1.. run function sacks:ui/row {i:70}
execute if score @s sack.beetroot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.beetroot_seeds matches 1.. run function sacks:ui/row {i:71}
execute if score @s sack.beetroot_seeds matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.beetroot_soup matches 1.. run function sacks:ui/row {i:166}
execute if score @s sack.beetroot_soup matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bell matches 1.. run function sacks:ui/row {i:167}
execute if score @s sack.bell matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.big_dripleaf matches 1.. run function sacks:ui/row {i:168}
execute if score @s sack.big_dripleaf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_boat matches 1.. run function sacks:ui/row {i:177}
execute if score @s sack.birch_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_chest_boat matches 1.. run function sacks:ui/row {i:296}
execute if score @s sack.birch_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_button matches 1.. run function sacks:ui/row {i:234}
execute if score @s sack.birch_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_door matches 1.. run function sacks:ui/row {i:549}
execute if score @s sack.birch_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_fence matches 1.. run function sacks:ui/row {i:620}
execute if score @s sack.birch_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_fence_gate matches 1.. run function sacks:ui/row {i:632}
execute if score @s sack.birch_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_hanging_sign matches 1.. run function sacks:ui/row {i:724}
execute if score @s sack.birch_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_leaves matches 1.. run function sacks:ui/row {i:819}
execute if score @s sack.birch_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_log matches 1.. run function sacks:ui/row {i:46}
execute if score @s sack.birch_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_planks matches 1.. run function sacks:ui/row {i:986}
execute if score @s sack.birch_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_pressure_plate matches 1.. run function sacks:ui/row {i:1075}
execute if score @s sack.birch_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_sapling matches 1.. run function sacks:ui/row {i:58}
execute if score @s sack.birch_sapling matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_shelf matches 1.. run function sacks:ui/row {i:1164}
execute if score @s sack.birch_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_sign matches 1.. run function sacks:ui/row {i:1184}
execute if score @s sack.birch_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_slab matches 1.. run function sacks:ui/row {i:1200}
execute if score @s sack.birch_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_stairs matches 1.. run function sacks:ui/row {i:1279}
execute if score @s sack.birch_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_trapdoor matches 1.. run function sacks:ui/row {i:1356}
execute if score @s sack.birch_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_wood matches 1.. run function sacks:ui/row {i:1482}
execute if score @s sack.birch_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_banner matches 1.. run function sacks:ui/row {i:129}
execute if score @s sack.black_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_bed matches 1.. run function sacks:ui/row {i:147}
execute if score @s sack.black_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_bundle matches 1.. run function sacks:ui/row {i:209}
execute if score @s sack.black_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_candle matches 1.. run function sacks:ui/row {i:252}
execute if score @s sack.black_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_carpet matches 1.. run function sacks:ui/row {i:269}
execute if score @s sack.black_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_concrete matches 1.. run function sacks:ui/row {i:352}
execute if score @s sack.black_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_concrete_powder matches 1.. run function sacks:ui/row {i:368}
execute if score @s sack.black_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_concrete_slab matches 1.. run function sacks:ui/row {i:384}
execute if score @s sack.black_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_concrete_stairs matches 1.. run function sacks:ui/row {i:400}
execute if score @s sack.black_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_cushion matches 1.. run function sacks:ui/row {i:462}
execute if score @s sack.black_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_dye matches 1.. run function sacks:ui/row {i:567}
execute if score @s sack.black_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_glazed_terracotta matches 1.. run function sacks:ui/row {i:673}
execute if score @s sack.black_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_harness matches 1.. run function sacks:ui/row {i:734}
execute if score @s sack.black_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_stained_glass matches 1.. run function sacks:ui/row {i:1245}
execute if score @s sack.black_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_stained_glass_pane matches 1.. run function sacks:ui/row {i:1261}
execute if score @s sack.black_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_terracotta matches 1.. run function sacks:ui/row {i:1329}
execute if score @s sack.black_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_wool matches 1.. run function sacks:ui/row {i:1506}
execute if score @s sack.black_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_wool_slab matches 1.. run function sacks:ui/row {i:1522}
execute if score @s sack.black_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_wool_stairs matches 1.. run function sacks:ui/row {i:1538}
execute if score @s sack.black_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blackstone matches 1.. run function sacks:ui/row {i:96}
execute if score @s sack.blackstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blackstone_slab matches 1.. run function sacks:ui/row {i:169}
execute if score @s sack.blackstone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blackstone_stairs matches 1.. run function sacks:ui/row {i:170}
execute if score @s sack.blackstone_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blackstone_wall matches 1.. run function sacks:ui/row {i:171}
execute if score @s sack.blackstone_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blade_pottery_sherd matches 1.. run function sacks:ui/row {i:172}
execute if score @s sack.blade_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blast_furnace matches 1.. run function sacks:ui/row {i:173}
execute if score @s sack.blast_furnace matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blaze_powder matches 1.. run function sacks:ui/row {i:174}
execute if score @s sack.blaze_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blaze_rod matches 1.. run function sacks:ui/row {i:102}
execute if score @s sack.blaze_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.amethyst_block matches 1.. run function sacks:ui/row {i:112}
execute if score @s sack.amethyst_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.coal_block matches 1.. run function sacks:ui/row {i:337}
execute if score @s sack.coal_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_block matches 1.. run function sacks:ui/row {i:427}
execute if score @s sack.copper_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_block matches 1.. run function sacks:ui/row {i:529}
execute if score @s sack.diamond_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.emerald_block matches 1.. run function sacks:ui/row {i:587}
execute if score @s sack.emerald_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gold_block matches 1.. run function sacks:ui/row {i:697}
execute if score @s sack.gold_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_block matches 1.. run function sacks:ui/row {i:785}
execute if score @s sack.iron_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lapis_block matches 1.. run function sacks:ui/row {i:806}
execute if score @s sack.lapis_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_block matches 1.. run function sacks:ui/row {i:923}
execute if score @s sack.netherite_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.quartz_block matches 1.. run function sacks:ui/row {i:1104}
execute if score @s sack.quartz_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raw_copper_block matches 1.. run function sacks:ui/row {i:1115}
execute if score @s sack.raw_copper_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raw_gold_block matches 1.. run function sacks:ui/row {i:1116}
execute if score @s sack.raw_gold_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raw_iron_block matches 1.. run function sacks:ui/row {i:1117}
execute if score @s sack.raw_iron_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.redstone_block matches 1.. run function sacks:ui/row {i:1119}
execute if score @s sack.redstone_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.resin_block matches 1.. run function sacks:ui/row {i:1125}
execute if score @s sack.resin_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_bamboo_block matches 1.. run function sacks:ui/row {i:175}
execute if score @s sack.stripped_bamboo_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_banner matches 1.. run function sacks:ui/row {i:130}
execute if score @s sack.blue_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_bed matches 1.. run function sacks:ui/row {i:148}
execute if score @s sack.blue_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_bundle matches 1.. run function sacks:ui/row {i:210}
execute if score @s sack.blue_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_candle matches 1.. run function sacks:ui/row {i:253}
execute if score @s sack.blue_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_carpet matches 1.. run function sacks:ui/row {i:270}
execute if score @s sack.blue_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_concrete matches 1.. run function sacks:ui/row {i:353}
execute if score @s sack.blue_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_concrete_powder matches 1.. run function sacks:ui/row {i:369}
execute if score @s sack.blue_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_concrete_slab matches 1.. run function sacks:ui/row {i:385}
execute if score @s sack.blue_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_concrete_stairs matches 1.. run function sacks:ui/row {i:401}
execute if score @s sack.blue_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_cushion matches 1.. run function sacks:ui/row {i:463}
execute if score @s sack.blue_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_dye matches 1.. run function sacks:ui/row {i:568}
execute if score @s sack.blue_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_egg matches 1.. run function sacks:ui/row {i:584}
execute if score @s sack.blue_egg matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_glazed_terracotta matches 1.. run function sacks:ui/row {i:674}
execute if score @s sack.blue_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_harness matches 1.. run function sacks:ui/row {i:735}
execute if score @s sack.blue_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_ice matches 1.. run function sacks:ui/row {i:771}
execute if score @s sack.blue_ice matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_orchid matches 1.. run function sacks:ui/row {i:947}
execute if score @s sack.blue_orchid matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_stained_glass matches 1.. run function sacks:ui/row {i:1246}
execute if score @s sack.blue_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_stained_glass_pane matches 1.. run function sacks:ui/row {i:1262}
execute if score @s sack.blue_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_terracotta matches 1.. run function sacks:ui/row {i:1330}
execute if score @s sack.blue_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_wool matches 1.. run function sacks:ui/row {i:1507}
execute if score @s sack.blue_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_wool_slab matches 1.. run function sacks:ui/row {i:1523}
execute if score @s sack.blue_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_wool_stairs matches 1.. run function sacks:ui/row {i:1539}
execute if score @s sack.blue_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bone matches 1.. run function sacks:ui/row {i:82}
execute if score @s sack.bone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bone_block matches 1.. run function sacks:ui/row {i:186}
execute if score @s sack.bone_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bone_meal matches 1.. run function sacks:ui/row {i:83}
execute if score @s sack.bone_meal matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.book matches 1.. run function sacks:ui/row {i:187}
execute if score @s sack.book matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.writable_book matches 1.. run function sacks:ui/row {i:1554}
execute if score @s sack.writable_book matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bookshelf matches 1.. run function sacks:ui/row {i:188}
execute if score @s sack.bookshelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bordure_indented_banner_pattern matches 1.. run function sacks:ui/row {i:189}
execute if score @s sack.bordure_indented_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.experience_bottle matches 1.. run function sacks:ui/row {i:600}
execute if score @s sack.experience_bottle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bow matches 1.. run function sacks:ui/row {i:190}
execute if score @s sack.bow matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bowl matches 1.. run function sacks:ui/row {i:191}
execute if score @s sack.bowl matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brain_coral matches 1.. run function sacks:ui/row {i:192}
execute if score @s sack.brain_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brain_coral_block matches 1.. run function sacks:ui/row {i:193}
execute if score @s sack.brain_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brain_coral_fan matches 1.. run function sacks:ui/row {i:194}
execute if score @s sack.brain_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bread matches 1.. run function sacks:ui/row {i:195}
execute if score @s sack.bread matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.breeze_rod matches 1.. run function sacks:ui/row {i:196}
execute if score @s sack.breeze_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brewer_pottery_sherd matches 1.. run function sacks:ui/row {i:197}
execute if score @s sack.brewer_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brewing_stand matches 1.. run function sacks:ui/row {i:198}
execute if score @s sack.brewing_stand matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brick matches 1.. run function sacks:ui/row {i:31}
execute if score @s sack.brick matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brick_slab matches 1.. run function sacks:ui/row {i:199}
execute if score @s sack.brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brick_stairs matches 1.. run function sacks:ui/row {i:200}
execute if score @s sack.brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brick_wall matches 1.. run function sacks:ui/row {i:201}
execute if score @s sack.brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bricks matches 1.. run function sacks:ui/row {i:202}
execute if score @s sack.bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brittle_ice matches 1.. run function sacks:ui/row {i:203}
execute if score @s sack.brittle_ice matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_banner matches 1.. run function sacks:ui/row {i:131}
execute if score @s sack.brown_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_bed matches 1.. run function sacks:ui/row {i:149}
execute if score @s sack.brown_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_bundle matches 1.. run function sacks:ui/row {i:211}
execute if score @s sack.brown_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_candle matches 1.. run function sacks:ui/row {i:254}
execute if score @s sack.brown_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_carpet matches 1.. run function sacks:ui/row {i:271}
execute if score @s sack.brown_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_concrete matches 1.. run function sacks:ui/row {i:354}
execute if score @s sack.brown_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_concrete_powder matches 1.. run function sacks:ui/row {i:370}
execute if score @s sack.brown_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_concrete_slab matches 1.. run function sacks:ui/row {i:386}
execute if score @s sack.brown_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_concrete_stairs matches 1.. run function sacks:ui/row {i:402}
execute if score @s sack.brown_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_cushion matches 1.. run function sacks:ui/row {i:464}
execute if score @s sack.brown_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_dye matches 1.. run function sacks:ui/row {i:569}
execute if score @s sack.brown_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_egg matches 1.. run function sacks:ui/row {i:585}
execute if score @s sack.brown_egg matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_glazed_terracotta matches 1.. run function sacks:ui/row {i:675}
execute if score @s sack.brown_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_harness matches 1.. run function sacks:ui/row {i:736}
execute if score @s sack.brown_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_mushroom matches 1.. run function sacks:ui/row {i:874}
execute if score @s sack.brown_mushroom matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_mushroom_block matches 1.. run function sacks:ui/row {i:876}
execute if score @s sack.brown_mushroom_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_stained_glass matches 1.. run function sacks:ui/row {i:1247}
execute if score @s sack.brown_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_stained_glass_pane matches 1.. run function sacks:ui/row {i:1263}
execute if score @s sack.brown_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_terracotta matches 1.. run function sacks:ui/row {i:1331}
execute if score @s sack.brown_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_wool matches 1.. run function sacks:ui/row {i:1508}
execute if score @s sack.brown_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_wool_slab matches 1.. run function sacks:ui/row {i:1524}
execute if score @s sack.brown_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_wool_stairs matches 1.. run function sacks:ui/row {i:1540}
execute if score @s sack.brown_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brush matches 1.. run function sacks:ui/row {i:204}
execute if score @s sack.brush matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bubble_coral matches 1.. run function sacks:ui/row {i:205}
execute if score @s sack.bubble_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bubble_coral_block matches 1.. run function sacks:ui/row {i:206}
execute if score @s sack.bubble_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bubble_coral_fan matches 1.. run function sacks:ui/row {i:207}
execute if score @s sack.bubble_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bucket matches 1.. run function sacks:ui/row {i:208}
execute if score @s sack.bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.axolotl_bucket matches 1.. run function sacks:ui/row {i:124}
execute if score @s sack.axolotl_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cod_bucket matches 1.. run function sacks:ui/row {i:348}
execute if score @s sack.cod_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pufferfish_bucket matches 1.. run function sacks:ui/row {i:1096}
execute if score @s sack.pufferfish_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.salmon_bucket matches 1.. run function sacks:ui/row {i:1140}
execute if score @s sack.salmon_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_cube_bucket matches 1.. run function sacks:ui/row {i:1314}
execute if score @s sack.sulfur_cube_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tadpole_bucket matches 1.. run function sacks:ui/row {i:1324}
execute if score @s sack.tadpole_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tropical_fish_bucket matches 1.. run function sacks:ui/row {i:1371}
execute if score @s sack.tropical_fish_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bundle matches 1.. run function sacks:ui/row {i:212}
execute if score @s sack.bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_ancient_city_map matches 1.. run function sacks:ui/row {i:226}
execute if score @s sack.buried_ancient_city_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_mineshaft_map matches 1.. run function sacks:ui/row {i:227}
execute if score @s sack.buried_mineshaft_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_treasure_map matches 1.. run function sacks:ui/row {i:228}
execute if score @s sack.buried_treasure_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_trial_chambers_map matches 1.. run function sacks:ui/row {i:229}
execute if score @s sack.buried_trial_chambers_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.burn_pottery_sherd matches 1.. run function sacks:ui/row {i:230}
execute if score @s sack.burn_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bush matches 1.. run function sacks:ui/row {i:231}
execute if score @s sack.bush matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chain_command_block matches 1.. run function sacks:ui/row {i:289}
execute if score @s sack.chain_command_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chainmail_boots matches 1.. run function sacks:ui/row {i:290}
execute if score @s sack.chainmail_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_boat matches 1.. run function sacks:ui/row {i:178}
execute if score @s sack.cherry_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_chest_boat matches 1.. run function sacks:ui/row {i:297}
execute if score @s sack.cherry_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_button matches 1.. run function sacks:ui/row {i:235}
execute if score @s sack.cherry_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_bookshelf matches 1.. run function sacks:ui/row {i:308}
execute if score @s sack.chiseled_bookshelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_nether_bricks matches 1.. run function sacks:ui/row {i:312}
execute if score @s sack.chiseled_nether_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_polished_blackstone matches 1.. run function sacks:ui/row {i:314}
execute if score @s sack.chiseled_polished_blackstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_quartz_block matches 1.. run function sacks:ui/row {i:315}
execute if score @s sack.chiseled_quartz_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_resin_bricks matches 1.. run function sacks:ui/row {i:317}
execute if score @s sack.chiseled_resin_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_stone_bricks matches 1.. run function sacks:ui/row {i:320}
execute if score @s sack.chiseled_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_tuff_bricks matches 1.. run function sacks:ui/row {i:323}
execute if score @s sack.chiseled_tuff_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_brick_slab matches 1.. run function sacks:ui/row {i:327}
execute if score @s sack.cinnabar_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_brick_stairs matches 1.. run function sacks:ui/row {i:328}
execute if score @s sack.cinnabar_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_brick_wall matches 1.. run function sacks:ui/row {i:329}
execute if score @s sack.cinnabar_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_bricks matches 1.. run function sacks:ui/row {i:330}
execute if score @s sack.cinnabar_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cocoa_beans matches 1.. run function sacks:ui/row {i:75}
execute if score @s sack.cocoa_beans matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_bars matches 1.. run function sacks:ui/row {i:426}
execute if score @s sack.copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_boots matches 1.. run function sacks:ui/row {i:428}
execute if score @s sack.copper_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_bulb matches 1.. run function sacks:ui/row {i:429}
execute if score @s sack.copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_deepslate_bricks matches 1.. run function sacks:ui/row {i:451}
execute if score @s sack.cracked_deepslate_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_nether_bricks matches 1.. run function sacks:ui/row {i:453}
execute if score @s sack.cracked_nether_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_polished_blackstone_bricks matches 1.. run function sacks:ui/row {i:454}
execute if score @s sack.cracked_polished_blackstone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_stone_bricks matches 1.. run function sacks:ui/row {i:455}
execute if score @s sack.cracked_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_button matches 1.. run function sacks:ui/row {i:236}
execute if score @s sack.crimson_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_banner matches 1.. run function sacks:ui/row {i:132}
execute if score @s sack.cyan_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_bed matches 1.. run function sacks:ui/row {i:150}
execute if score @s sack.cyan_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_bundle matches 1.. run function sacks:ui/row {i:213}
execute if score @s sack.cyan_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_boat matches 1.. run function sacks:ui/row {i:179}
execute if score @s sack.dark_oak_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_chest_boat matches 1.. run function sacks:ui/row {i:298}
execute if score @s sack.dark_oak_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_button matches 1.. run function sacks:ui/row {i:237}
execute if score @s sack.dark_oak_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_brain_coral matches 1.. run function sacks:ui/row {i:492}
execute if score @s sack.dead_brain_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_brain_coral_block matches 1.. run function sacks:ui/row {i:493}
execute if score @s sack.dead_brain_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_brain_coral_fan matches 1.. run function sacks:ui/row {i:494}
execute if score @s sack.dead_brain_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_bubble_coral matches 1.. run function sacks:ui/row {i:495}
execute if score @s sack.dead_bubble_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_bubble_coral_block matches 1.. run function sacks:ui/row {i:496}
execute if score @s sack.dead_bubble_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_bubble_coral_fan matches 1.. run function sacks:ui/row {i:497}
execute if score @s sack.dead_bubble_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_bush matches 1.. run function sacks:ui/row {i:498}
execute if score @s sack.dead_bush matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_fire_coral_block matches 1.. run function sacks:ui/row {i:500}
execute if score @s sack.dead_fire_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_horn_coral_block matches 1.. run function sacks:ui/row {i:503}
execute if score @s sack.dead_horn_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_tube_coral_block matches 1.. run function sacks:ui/row {i:506}
execute if score @s sack.dead_tube_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_brick_slab matches 1.. run function sacks:ui/row {i:509}
execute if score @s sack.deepslate_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_brick_stairs matches 1.. run function sacks:ui/row {i:510}
execute if score @s sack.deepslate_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_brick_wall matches 1.. run function sacks:ui/row {i:511}
execute if score @s sack.deepslate_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_bricks matches 1.. run function sacks:ui/row {i:512}
execute if score @s sack.deepslate_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_boots matches 1.. run function sacks:ui/row {i:530}
execute if score @s sack.diamond_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dragon_breath matches 1.. run function sacks:ui/row {i:559}
execute if score @s sack.dragon_breath matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dried_kelp_block matches 1.. run function sacks:ui/row {i:564}
execute if score @s sack.dried_kelp_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.enchanted_book matches 1.. run function sacks:ui/row {i:589}
execute if score @s sack.enchanted_book matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.end_stone_brick_slab matches 1.. run function sacks:ui/row {i:594}
execute if score @s sack.end_stone_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.end_stone_brick_stairs matches 1.. run function sacks:ui/row {i:595}
execute if score @s sack.end_stone_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.end_stone_brick_wall matches 1.. run function sacks:ui/row {i:596}
execute if score @s sack.end_stone_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.end_stone_bricks matches 1.. run function sacks:ui/row {i:597}
execute if score @s sack.end_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_bars matches 1.. run function sacks:ui/row {i:604}
execute if score @s sack.exposed_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_bulb matches 1.. run function sacks:ui/row {i:605}
execute if score @s sack.exposed_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.field_masoned_banner_pattern matches 1.. run function sacks:ui/row {i:644}
execute if score @s sack.field_masoned_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.fire_coral_block matches 1.. run function sacks:ui/row {i:648}
execute if score @s sack.fire_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.firefly_bush matches 1.. run function sacks:ui/row {i:650}
execute if score @s sack.firefly_bush matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gilded_blackstone matches 1.. run function sacks:ui/row {i:670}
execute if score @s sack.gilded_blackstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glass_bottle matches 1.. run function sacks:ui/row {i:671}
execute if score @s sack.glass_bottle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glow_berries matches 1.. run function sacks:ui/row {i:691}
execute if score @s sack.glow_berries matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_boots matches 1.. run function sacks:ui/row {i:701}
execute if score @s sack.golden_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.grass_block matches 1.. run function sacks:ui/row {i:717}
execute if score @s sack.grass_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_banner matches 1.. run function sacks:ui/row {i:133}
execute if score @s sack.gray_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_bed matches 1.. run function sacks:ui/row {i:151}
execute if score @s sack.gray_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_bundle matches 1.. run function sacks:ui/row {i:214}
execute if score @s sack.gray_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_banner matches 1.. run function sacks:ui/row {i:134}
execute if score @s sack.green_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_bed matches 1.. run function sacks:ui/row {i:152}
execute if score @s sack.green_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_bundle matches 1.. run function sacks:ui/row {i:215}
execute if score @s sack.green_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.hay_block matches 1.. run function sacks:ui/row {i:750}
execute if score @s sack.hay_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.honey_block matches 1.. run function sacks:ui/row {i:756}
execute if score @s sack.honey_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.honey_bottle matches 1.. run function sacks:ui/row {i:757}
execute if score @s sack.honey_bottle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.honeycomb_block matches 1.. run function sacks:ui/row {i:759}
execute if score @s sack.honeycomb_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.horn_coral_block matches 1.. run function sacks:ui/row {i:763}
execute if score @s sack.horn_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ice_ball matches 1.. run function sacks:ui/row {i:773}
execute if score @s sack.ice_ball matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_chiseled_stone_bricks matches 1.. run function sacks:ui/row {i:776}
execute if score @s sack.infested_chiseled_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_cracked_stone_bricks matches 1.. run function sacks:ui/row {i:778}
execute if score @s sack.infested_cracked_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_mossy_stone_bricks matches 1.. run function sacks:ui/row {i:780}
execute if score @s sack.infested_mossy_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_stone_bricks matches 1.. run function sacks:ui/row {i:782}
execute if score @s sack.infested_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_bars matches 1.. run function sacks:ui/row {i:784}
execute if score @s sack.iron_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_boots matches 1.. run function sacks:ui/row {i:786}
execute if score @s sack.iron_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_boat matches 1.. run function sacks:ui/row {i:180}
execute if score @s sack.jungle_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_chest_boat matches 1.. run function sacks:ui/row {i:299}
execute if score @s sack.jungle_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_button matches 1.. run function sacks:ui/row {i:238}
execute if score @s sack.jungle_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.large_amethyst_bud matches 1.. run function sacks:ui/row {i:808}
execute if score @s sack.large_amethyst_bud matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lava_bucket matches 1.. run function sacks:ui/row {i:810}
execute if score @s sack.lava_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.leather_boots matches 1.. run function sacks:ui/row {i:813}
execute if score @s sack.leather_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_banner matches 1.. run function sacks:ui/row {i:135}
execute if score @s sack.light_blue_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_bed matches 1.. run function sacks:ui/row {i:153}
execute if score @s sack.light_blue_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_bundle matches 1.. run function sacks:ui/row {i:216}
execute if score @s sack.light_blue_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_candle matches 1.. run function sacks:ui/row {i:259}
execute if score @s sack.light_blue_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_carpet matches 1.. run function sacks:ui/row {i:275}
execute if score @s sack.light_blue_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_concrete matches 1.. run function sacks:ui/row {i:358}
execute if score @s sack.light_blue_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_concrete_powder matches 1.. run function sacks:ui/row {i:374}
execute if score @s sack.light_blue_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_concrete_slab matches 1.. run function sacks:ui/row {i:390}
execute if score @s sack.light_blue_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_concrete_stairs matches 1.. run function sacks:ui/row {i:406}
execute if score @s sack.light_blue_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_cushion matches 1.. run function sacks:ui/row {i:468}
execute if score @s sack.light_blue_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_dye matches 1.. run function sacks:ui/row {i:573}
execute if score @s sack.light_blue_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_glazed_terracotta matches 1.. run function sacks:ui/row {i:679}
execute if score @s sack.light_blue_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_harness matches 1.. run function sacks:ui/row {i:740}
execute if score @s sack.light_blue_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_stained_glass matches 1.. run function sacks:ui/row {i:1251}
execute if score @s sack.light_blue_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_stained_glass_pane matches 1.. run function sacks:ui/row {i:1267}
execute if score @s sack.light_blue_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_terracotta matches 1.. run function sacks:ui/row {i:1335}
execute if score @s sack.light_blue_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_wool matches 1.. run function sacks:ui/row {i:1512}
execute if score @s sack.light_blue_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_wool_slab matches 1.. run function sacks:ui/row {i:1528}
execute if score @s sack.light_blue_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_wool_stairs matches 1.. run function sacks:ui/row {i:1544}
execute if score @s sack.light_blue_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_banner matches 1.. run function sacks:ui/row {i:136}
execute if score @s sack.light_gray_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_bed matches 1.. run function sacks:ui/row {i:154}
execute if score @s sack.light_gray_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_bundle matches 1.. run function sacks:ui/row {i:217}
execute if score @s sack.light_gray_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_banner matches 1.. run function sacks:ui/row {i:137}
execute if score @s sack.lime_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_bed matches 1.. run function sacks:ui/row {i:155}
execute if score @s sack.lime_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_bundle matches 1.. run function sacks:ui/row {i:218}
execute if score @s sack.lime_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_banner matches 1.. run function sacks:ui/row {i:138}
execute if score @s sack.magenta_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_bed matches 1.. run function sacks:ui/row {i:156}
execute if score @s sack.magenta_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_bundle matches 1.. run function sacks:ui/row {i:219}
execute if score @s sack.magenta_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magma_block matches 1.. run function sacks:ui/row {i:847}
execute if score @s sack.magma_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_boat matches 1.. run function sacks:ui/row {i:181}
execute if score @s sack.mangrove_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_chest_boat matches 1.. run function sacks:ui/row {i:300}
execute if score @s sack.mangrove_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_button matches 1.. run function sacks:ui/row {i:239}
execute if score @s sack.mangrove_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.medium_amethyst_bud matches 1.. run function sacks:ui/row {i:849}
execute if score @s sack.medium_amethyst_bud matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.milk_bucket matches 1.. run function sacks:ui/row {i:852}
execute if score @s sack.milk_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.moss_block matches 1.. run function sacks:ui/row {i:42}
execute if score @s sack.moss_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_stone_brick_slab matches 1.. run function sacks:ui/row {i:864}
execute if score @s sack.mossy_stone_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_stone_brick_stairs matches 1.. run function sacks:ui/row {i:865}
execute if score @s sack.mossy_stone_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_stone_brick_wall matches 1.. run function sacks:ui/row {i:866}
execute if score @s sack.mossy_stone_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_stone_bricks matches 1.. run function sacks:ui/row {i:867}
execute if score @s sack.mossy_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mud_brick_slab matches 1.. run function sacks:ui/row {i:869}
execute if score @s sack.mud_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mud_brick_stairs matches 1.. run function sacks:ui/row {i:870}
execute if score @s sack.mud_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mud_brick_wall matches 1.. run function sacks:ui/row {i:871}
execute if score @s sack.mud_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mud_bricks matches 1.. run function sacks:ui/row {i:872}
execute if score @s sack.mud_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick matches 1.. run function sacks:ui/row {i:907}
execute if score @s sack.nether_brick matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick_fence matches 1.. run function sacks:ui/row {i:908}
execute if score @s sack.nether_brick_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick_slab matches 1.. run function sacks:ui/row {i:909}
execute if score @s sack.nether_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick_stairs matches 1.. run function sacks:ui/row {i:911}
execute if score @s sack.nether_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick_wall matches 1.. run function sacks:ui/row {i:913}
execute if score @s sack.nether_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_bricks matches 1.. run function sacks:ui/row {i:915}
execute if score @s sack.nether_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_wart_block matches 1.. run function sacks:ui/row {i:921}
execute if score @s sack.nether_wart_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_boots matches 1.. run function sacks:ui/row {i:924}
execute if score @s sack.netherite_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.note_block matches 1.. run function sacks:ui/row {i:938}
execute if score @s sack.note_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_boat matches 1.. run function sacks:ui/row {i:182}
execute if score @s sack.oak_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_chest_boat matches 1.. run function sacks:ui/row {i:301}
execute if score @s sack.oak_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_button matches 1.. run function sacks:ui/row {i:240}
execute if score @s sack.oak_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ominous_bottle matches 1.. run function sacks:ui/row {i:944}
execute if score @s sack.ominous_bottle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_banner matches 1.. run function sacks:ui/row {i:139}
execute if score @s sack.orange_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_bed matches 1.. run function sacks:ui/row {i:157}
execute if score @s sack.orange_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_bundle matches 1.. run function sacks:ui/row {i:220}
execute if score @s sack.orange_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_bars matches 1.. run function sacks:ui/row {i:951}
execute if score @s sack.oxidized_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_bulb matches 1.. run function sacks:ui/row {i:952}
execute if score @s sack.oxidized_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.packed_ice_brick_slab matches 1.. run function sacks:ui/row {i:965}
execute if score @s sack.packed_ice_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.packed_ice_brick_stairs matches 1.. run function sacks:ui/row {i:966}
execute if score @s sack.packed_ice_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.packed_ice_brick_wall matches 1.. run function sacks:ui/row {i:967}
execute if score @s sack.packed_ice_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.packed_ice_bricks matches 1.. run function sacks:ui/row {i:968}
execute if score @s sack.packed_ice_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_moss_block matches 1.. run function sacks:ui/row {i:972}
execute if score @s sack.pale_moss_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_boat matches 1.. run function sacks:ui/row {i:183}
execute if score @s sack.pale_oak_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_chest_boat matches 1.. run function sacks:ui/row {i:302}
execute if score @s sack.pale_oak_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_button matches 1.. run function sacks:ui/row {i:241}
execute if score @s sack.pale_oak_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_banner matches 1.. run function sacks:ui/row {i:140}
execute if score @s sack.pink_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_bed matches 1.. run function sacks:ui/row {i:158}
execute if score @s sack.pink_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_bundle matches 1.. run function sacks:ui/row {i:221}
execute if score @s sack.pink_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_basalt matches 1.. run function sacks:ui/row {i:1003}
execute if score @s sack.polished_basalt matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone matches 1.. run function sacks:ui/row {i:1004}
execute if score @s sack.polished_blackstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_brick_slab matches 1.. run function sacks:ui/row {i:1005}
execute if score @s sack.polished_blackstone_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_brick_stairs matches 1.. run function sacks:ui/row {i:1006}
execute if score @s sack.polished_blackstone_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_brick_wall matches 1.. run function sacks:ui/row {i:1007}
execute if score @s sack.polished_blackstone_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_bricks matches 1.. run function sacks:ui/row {i:1008}
execute if score @s sack.polished_blackstone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_button matches 1.. run function sacks:ui/row {i:1009}
execute if score @s sack.polished_blackstone_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_pressure_plate matches 1.. run function sacks:ui/row {i:1010}
execute if score @s sack.polished_blackstone_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_slab matches 1.. run function sacks:ui/row {i:1011}
execute if score @s sack.polished_blackstone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_stairs matches 1.. run function sacks:ui/row {i:1012}
execute if score @s sack.polished_blackstone_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_wall matches 1.. run function sacks:ui/row {i:1013}
execute if score @s sack.polished_blackstone_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_calcite_brick_slab matches 1.. run function sacks:ui/row {i:1015}
execute if score @s sack.polished_calcite_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_calcite_brick_stairs matches 1.. run function sacks:ui/row {i:1016}
execute if score @s sack.polished_calcite_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_calcite_brick_wall matches 1.. run function sacks:ui/row {i:1017}
execute if score @s sack.polished_calcite_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_calcite_bricks matches 1.. run function sacks:ui/row {i:1018}
execute if score @s sack.polished_calcite_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_boat matches 1.. run function sacks:ui/row {i:1044}
execute if score @s sack.poplar_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_chest_boat matches 1.. run function sacks:ui/row {i:1046}
execute if score @s sack.poplar_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_button matches 1.. run function sacks:ui/row {i:1045}
execute if score @s sack.poplar_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.powder_snow_bucket matches 1.. run function sacks:ui/row {i:1071}
execute if score @s sack.powder_snow_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_brick_slab matches 1.. run function sacks:ui/row {i:1086}
execute if score @s sack.prismarine_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_brick_stairs matches 1.. run function sacks:ui/row {i:1087}
execute if score @s sack.prismarine_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_bricks matches 1.. run function sacks:ui/row {i:1088}
execute if score @s sack.prismarine_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_banner matches 1.. run function sacks:ui/row {i:141}
execute if score @s sack.purple_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_bed matches 1.. run function sacks:ui/row {i:159}
execute if score @s sack.purple_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_bundle matches 1.. run function sacks:ui/row {i:222}
execute if score @s sack.purple_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purpur_block matches 1.. run function sacks:ui/row {i:1099}
execute if score @s sack.purpur_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.quartz_bricks matches 1.. run function sacks:ui/row {i:1105}
execute if score @s sack.quartz_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.beef matches 1.. run function sacks:ui/row {i:164}
execute if score @s sack.beef matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_banner matches 1.. run function sacks:ui/row {i:142}
execute if score @s sack.red_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_bed matches 1.. run function sacks:ui/row {i:160}
execute if score @s sack.red_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_bundle matches 1.. run function sacks:ui/row {i:223}
execute if score @s sack.red_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_mushroom_block matches 1.. run function sacks:ui/row {i:877}
execute if score @s sack.red_mushroom_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_nether_brick_slab matches 1.. run function sacks:ui/row {i:910}
execute if score @s sack.red_nether_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_nether_brick_stairs matches 1.. run function sacks:ui/row {i:912}
execute if score @s sack.red_nether_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_nether_brick_wall matches 1.. run function sacks:ui/row {i:914}
execute if score @s sack.red_nether_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_nether_bricks matches 1.. run function sacks:ui/row {i:916}
execute if score @s sack.red_nether_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.repeating_command_block matches 1.. run function sacks:ui/row {i:1124}
execute if score @s sack.repeating_command_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.resin_brick matches 1.. run function sacks:ui/row {i:1126}
execute if score @s sack.resin_brick matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.resin_brick_slab matches 1.. run function sacks:ui/row {i:1127}
execute if score @s sack.resin_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.resin_brick_stairs matches 1.. run function sacks:ui/row {i:1128}
execute if score @s sack.resin_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.resin_brick_wall matches 1.. run function sacks:ui/row {i:1129}
execute if score @s sack.resin_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.resin_bricks matches 1.. run function sacks:ui/row {i:1130}
execute if score @s sack.resin_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.rose_bush matches 1.. run function sacks:ui/row {i:1137}
execute if score @s sack.rose_bush matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.shulker_box matches 1.. run function sacks:ui/row {i:1180}
execute if score @s sack.shulker_box matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.slime_ball matches 1.. run function sacks:ui/row {i:88}
execute if score @s sack.slime_ball matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.slime_block matches 1.. run function sacks:ui/row {i:1210}
execute if score @s sack.slime_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.small_amethyst_bud matches 1.. run function sacks:ui/row {i:1211}
execute if score @s sack.small_amethyst_bud matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_basalt matches 1.. run function sacks:ui/row {i:1215}
execute if score @s sack.smooth_basalt matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_quartz matches 1.. run function sacks:ui/row {i:1216}
execute if score @s sack.smooth_quartz matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.snow_block matches 1.. run function sacks:ui/row {i:1230}
execute if score @s sack.snow_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.snow_brick_slab matches 1.. run function sacks:ui/row {i:1231}
execute if score @s sack.snow_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.snow_brick_stairs matches 1.. run function sacks:ui/row {i:1232}
execute if score @s sack.snow_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.snow_brick_wall matches 1.. run function sacks:ui/row {i:1233}
execute if score @s sack.snow_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.snow_bricks matches 1.. run function sacks:ui/row {i:1234}
execute if score @s sack.snow_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spore_blossom matches 1.. run function sacks:ui/row {i:1243}
execute if score @s sack.spore_blossom matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_boat matches 1.. run function sacks:ui/row {i:184}
execute if score @s sack.spruce_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_chest_boat matches 1.. run function sacks:ui/row {i:303}
execute if score @s sack.spruce_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_button matches 1.. run function sacks:ui/row {i:242}
execute if score @s sack.spruce_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_brick_slab matches 1.. run function sacks:ui/row {i:1293}
execute if score @s sack.stone_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_brick_stairs matches 1.. run function sacks:ui/row {i:1294}
execute if score @s sack.stone_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_brick_wall matches 1.. run function sacks:ui/row {i:1295}
execute if score @s sack.stone_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_bricks matches 1.. run function sacks:ui/row {i:1296}
execute if score @s sack.stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_button matches 1.. run function sacks:ui/row {i:1297}
execute if score @s sack.stone_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.straw_bed matches 1.. run function sacks:ui/row {i:1307}
execute if score @s sack.straw_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_birch_log matches 1.. run function sacks:ui/row {i:837}
execute if score @s sack.stripped_birch_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_birch_wood matches 1.. run function sacks:ui/row {i:1491}
execute if score @s sack.stripped_birch_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_brick_slab matches 1.. run function sacks:ui/row {i:1310}
execute if score @s sack.sulfur_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_brick_stairs matches 1.. run function sacks:ui/row {i:1311}
execute if score @s sack.sulfur_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_brick_wall matches 1.. run function sacks:ui/row {i:1312}
execute if score @s sack.sulfur_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_bricks matches 1.. run function sacks:ui/row {i:1313}
execute if score @s sack.sulfur_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sweet_berries matches 1.. run function sacks:ui/row {i:76}
execute if score @s sack.sweet_berries matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tube_coral_block matches 1.. run function sacks:ui/row {i:1373}
execute if score @s sack.tube_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_brick_slab matches 1.. run function sacks:ui/row {i:1375}
execute if score @s sack.tuff_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_brick_stairs matches 1.. run function sacks:ui/row {i:1376}
execute if score @s sack.tuff_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_brick_wall matches 1.. run function sacks:ui/row {i:1377}
execute if score @s sack.tuff_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_bricks matches 1.. run function sacks:ui/row {i:1378}
execute if score @s sack.tuff_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_button matches 1.. run function sacks:ui/row {i:243}
execute if score @s sack.warped_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_wart_block matches 1.. run function sacks:ui/row {i:1395}
execute if score @s sack.warped_wart_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.water_bucket matches 1.. run function sacks:ui/row {i:1396}
execute if score @s sack.water_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_block matches 1.. run function sacks:ui/row {i:1399}
execute if score @s sack.waxed_copper_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_bars matches 1.. run function sacks:ui/row {i:1398}
execute if score @s sack.waxed_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_bulb matches 1.. run function sacks:ui/row {i:1400}
execute if score @s sack.waxed_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_bars matches 1.. run function sacks:ui/row {i:1413}
execute if score @s sack.waxed_exposed_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_bulb matches 1.. run function sacks:ui/row {i:1414}
execute if score @s sack.waxed_exposed_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_bars matches 1.. run function sacks:ui/row {i:1429}
execute if score @s sack.waxed_oxidized_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_bulb matches 1.. run function sacks:ui/row {i:1430}
execute if score @s sack.waxed_oxidized_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_bars matches 1.. run function sacks:ui/row {i:1444}
execute if score @s sack.waxed_weathered_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_bulb matches 1.. run function sacks:ui/row {i:1445}
execute if score @s sack.waxed_weathered_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_bars matches 1.. run function sacks:ui/row {i:1460}
execute if score @s sack.weathered_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_bulb matches 1.. run function sacks:ui/row {i:1461}
execute if score @s sack.weathered_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_banner matches 1.. run function sacks:ui/row {i:143}
execute if score @s sack.white_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_bed matches 1.. run function sacks:ui/row {i:161}
execute if score @s sack.white_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_bundle matches 1.. run function sacks:ui/row {i:224}
execute if score @s sack.white_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.written_book matches 1.. run function sacks:ui/row {i:1555}
execute if score @s sack.written_book matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_banner matches 1.. run function sacks:ui/row {i:144}
execute if score @s sack.yellow_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_bed matches 1.. run function sacks:ui/row {i:162}
execute if score @s sack.yellow_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_bundle matches 1.. run function sacks:ui/row {i:225}
execute if score @s sack.yellow_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with B.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
