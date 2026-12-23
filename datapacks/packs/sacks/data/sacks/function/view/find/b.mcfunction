# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: B","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.acacia_boat matches 1.. run function sacks:ui/row {i:176}
execute if score @s sack.acacia_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_chest_boat matches 1.. run function sacks:ui/row {i:290}
execute if score @s sack.acacia_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_button matches 1.. run function sacks:ui/row {i:231}
execute if score @s sack.acacia_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.azure_bluet matches 1.. run function sacks:ui/row {i:127}
execute if score @s sack.azure_bluet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.baked_potato matches 1.. run function sacks:ui/row {i:128}
execute if score @s sack.baked_potato matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo matches 1.. run function sacks:ui/row {i:78}
execute if score @s sack.bamboo matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_block matches 1.. run function sacks:ui/row {i:53}
execute if score @s sack.bamboo_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_button matches 1.. run function sacks:ui/row {i:232}
execute if score @s sack.bamboo_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_door matches 1.. run function sacks:ui/row {i:541}
execute if score @s sack.bamboo_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_fence matches 1.. run function sacks:ui/row {i:612}
execute if score @s sack.bamboo_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_fence_gate matches 1.. run function sacks:ui/row {i:624}
execute if score @s sack.bamboo_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_hanging_sign matches 1.. run function sacks:ui/row {i:716}
execute if score @s sack.bamboo_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_mosaic matches 1.. run function sacks:ui/row {i:846}
execute if score @s sack.bamboo_mosaic matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_mosaic_slab matches 1.. run function sacks:ui/row {i:847}
execute if score @s sack.bamboo_mosaic_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_mosaic_stairs matches 1.. run function sacks:ui/row {i:848}
execute if score @s sack.bamboo_mosaic_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_planks matches 1.. run function sacks:ui/row {i:970}
execute if score @s sack.bamboo_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_pressure_plate matches 1.. run function sacks:ui/row {i:1051}
execute if score @s sack.bamboo_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_raft matches 1.. run function sacks:ui/row {i:1089}
execute if score @s sack.bamboo_raft matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_chest_raft matches 1.. run function sacks:ui/row {i:300}
execute if score @s sack.bamboo_chest_raft matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_shelf matches 1.. run function sacks:ui/row {i:1140}
execute if score @s sack.bamboo_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_sign matches 1.. run function sacks:ui/row {i:1160}
execute if score @s sack.bamboo_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_slab matches 1.. run function sacks:ui/row {i:1176}
execute if score @s sack.bamboo_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_stairs matches 1.. run function sacks:ui/row {i:1251}
execute if score @s sack.bamboo_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_trapdoor matches 1.. run function sacks:ui/row {i:1328}
execute if score @s sack.bamboo_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.creeper_banner_pattern matches 1.. run function sacks:ui/row {i:452}
execute if score @s sack.creeper_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flow_banner_pattern matches 1.. run function sacks:ui/row {i:650}
execute if score @s sack.flow_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flower_banner_pattern matches 1.. run function sacks:ui/row {i:652}
execute if score @s sack.flower_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.globe_banner_pattern matches 1.. run function sacks:ui/row {i:683}
execute if score @s sack.globe_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.guster_banner_pattern matches 1.. run function sacks:ui/row {i:712}
execute if score @s sack.guster_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mojang_banner_pattern matches 1.. run function sacks:ui/row {i:845}
execute if score @s sack.mojang_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.piglin_banner_pattern matches 1.. run function sacks:ui/row {i:963}
execute if score @s sack.piglin_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.skull_banner_pattern matches 1.. run function sacks:ui/row {i:1173}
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
execute if score @s sack.birch_chest_boat matches 1.. run function sacks:ui/row {i:291}
execute if score @s sack.birch_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_button matches 1.. run function sacks:ui/row {i:233}
execute if score @s sack.birch_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_door matches 1.. run function sacks:ui/row {i:542}
execute if score @s sack.birch_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_fence matches 1.. run function sacks:ui/row {i:613}
execute if score @s sack.birch_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_fence_gate matches 1.. run function sacks:ui/row {i:625}
execute if score @s sack.birch_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_hanging_sign matches 1.. run function sacks:ui/row {i:717}
execute if score @s sack.birch_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_leaves matches 1.. run function sacks:ui/row {i:809}
execute if score @s sack.birch_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_log matches 1.. run function sacks:ui/row {i:46}
execute if score @s sack.birch_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_planks matches 1.. run function sacks:ui/row {i:971}
execute if score @s sack.birch_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_pressure_plate matches 1.. run function sacks:ui/row {i:1052}
execute if score @s sack.birch_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_sapling matches 1.. run function sacks:ui/row {i:58}
execute if score @s sack.birch_sapling matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_shelf matches 1.. run function sacks:ui/row {i:1141}
execute if score @s sack.birch_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_sign matches 1.. run function sacks:ui/row {i:1161}
execute if score @s sack.birch_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_slab matches 1.. run function sacks:ui/row {i:1177}
execute if score @s sack.birch_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_stairs matches 1.. run function sacks:ui/row {i:1252}
execute if score @s sack.birch_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_trapdoor matches 1.. run function sacks:ui/row {i:1329}
execute if score @s sack.birch_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_wood matches 1.. run function sacks:ui/row {i:1455}
execute if score @s sack.birch_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_banner matches 1.. run function sacks:ui/row {i:129}
execute if score @s sack.black_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_bed matches 1.. run function sacks:ui/row {i:147}
execute if score @s sack.black_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_bundle matches 1.. run function sacks:ui/row {i:208}
execute if score @s sack.black_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_candle matches 1.. run function sacks:ui/row {i:247}
execute if score @s sack.black_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_carpet matches 1.. run function sacks:ui/row {i:264}
execute if score @s sack.black_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_concrete matches 1.. run function sacks:ui/row {i:345}
execute if score @s sack.black_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_concrete_powder matches 1.. run function sacks:ui/row {i:361}
execute if score @s sack.black_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_concrete_slab matches 1.. run function sacks:ui/row {i:377}
execute if score @s sack.black_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_concrete_stairs matches 1.. run function sacks:ui/row {i:393}
execute if score @s sack.black_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_cushion matches 1.. run function sacks:ui/row {i:455}
execute if score @s sack.black_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_dye matches 1.. run function sacks:ui/row {i:560}
execute if score @s sack.black_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_glazed_terracotta matches 1.. run function sacks:ui/row {i:666}
execute if score @s sack.black_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_harness matches 1.. run function sacks:ui/row {i:727}
execute if score @s sack.black_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_stained_glass matches 1.. run function sacks:ui/row {i:1218}
execute if score @s sack.black_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_stained_glass_pane matches 1.. run function sacks:ui/row {i:1234}
execute if score @s sack.black_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_terracotta matches 1.. run function sacks:ui/row {i:1302}
execute if score @s sack.black_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_wool matches 1.. run function sacks:ui/row {i:1479}
execute if score @s sack.black_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_wool_slab matches 1.. run function sacks:ui/row {i:1495}
execute if score @s sack.black_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_wool_stairs matches 1.. run function sacks:ui/row {i:1511}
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
execute if score @s sack.coal_block matches 1.. run function sacks:ui/row {i:330}
execute if score @s sack.coal_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_block matches 1.. run function sacks:ui/row {i:420}
execute if score @s sack.copper_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_block matches 1.. run function sacks:ui/row {i:522}
execute if score @s sack.diamond_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.emerald_block matches 1.. run function sacks:ui/row {i:580}
execute if score @s sack.emerald_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gold_block matches 1.. run function sacks:ui/row {i:690}
execute if score @s sack.gold_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_block matches 1.. run function sacks:ui/row {i:775}
execute if score @s sack.iron_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lapis_block matches 1.. run function sacks:ui/row {i:796}
execute if score @s sack.lapis_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_block matches 1.. run function sacks:ui/row {i:912}
execute if score @s sack.netherite_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.quartz_block matches 1.. run function sacks:ui/row {i:1081}
execute if score @s sack.quartz_block matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.stripped_bamboo_block matches 1.. run function sacks:ui/row {i:175}
execute if score @s sack.stripped_bamboo_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_banner matches 1.. run function sacks:ui/row {i:130}
execute if score @s sack.blue_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_bed matches 1.. run function sacks:ui/row {i:148}
execute if score @s sack.blue_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_bundle matches 1.. run function sacks:ui/row {i:209}
execute if score @s sack.blue_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_candle matches 1.. run function sacks:ui/row {i:248}
execute if score @s sack.blue_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_carpet matches 1.. run function sacks:ui/row {i:265}
execute if score @s sack.blue_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_concrete matches 1.. run function sacks:ui/row {i:346}
execute if score @s sack.blue_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_concrete_powder matches 1.. run function sacks:ui/row {i:362}
execute if score @s sack.blue_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_concrete_slab matches 1.. run function sacks:ui/row {i:378}
execute if score @s sack.blue_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_concrete_stairs matches 1.. run function sacks:ui/row {i:394}
execute if score @s sack.blue_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_cushion matches 1.. run function sacks:ui/row {i:456}
execute if score @s sack.blue_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_dye matches 1.. run function sacks:ui/row {i:561}
execute if score @s sack.blue_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_egg matches 1.. run function sacks:ui/row {i:577}
execute if score @s sack.blue_egg matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_glazed_terracotta matches 1.. run function sacks:ui/row {i:667}
execute if score @s sack.blue_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_harness matches 1.. run function sacks:ui/row {i:728}
execute if score @s sack.blue_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_ice matches 1.. run function sacks:ui/row {i:764}
execute if score @s sack.blue_ice matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_orchid matches 1.. run function sacks:ui/row {i:936}
execute if score @s sack.blue_orchid matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_stained_glass matches 1.. run function sacks:ui/row {i:1219}
execute if score @s sack.blue_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_stained_glass_pane matches 1.. run function sacks:ui/row {i:1235}
execute if score @s sack.blue_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_terracotta matches 1.. run function sacks:ui/row {i:1303}
execute if score @s sack.blue_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_wool matches 1.. run function sacks:ui/row {i:1480}
execute if score @s sack.blue_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_wool_slab matches 1.. run function sacks:ui/row {i:1496}
execute if score @s sack.blue_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_wool_stairs matches 1.. run function sacks:ui/row {i:1512}
execute if score @s sack.blue_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bone matches 1.. run function sacks:ui/row {i:82}
execute if score @s sack.bone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bone_block matches 1.. run function sacks:ui/row {i:186}
execute if score @s sack.bone_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bone_meal matches 1.. run function sacks:ui/row {i:83}
execute if score @s sack.bone_meal matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.book matches 1.. run function sacks:ui/row {i:187}
execute if score @s sack.book matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.writable_book matches 1.. run function sacks:ui/row {i:1527}
execute if score @s sack.writable_book matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bookshelf matches 1.. run function sacks:ui/row {i:188}
execute if score @s sack.bookshelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bordure_indented_banner_pattern matches 1.. run function sacks:ui/row {i:189}
execute if score @s sack.bordure_indented_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.experience_bottle matches 1.. run function sacks:ui/row {i:593}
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
execute if score @s sack.brown_banner matches 1.. run function sacks:ui/row {i:131}
execute if score @s sack.brown_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_bed matches 1.. run function sacks:ui/row {i:149}
execute if score @s sack.brown_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_bundle matches 1.. run function sacks:ui/row {i:210}
execute if score @s sack.brown_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_candle matches 1.. run function sacks:ui/row {i:249}
execute if score @s sack.brown_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_carpet matches 1.. run function sacks:ui/row {i:266}
execute if score @s sack.brown_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_concrete matches 1.. run function sacks:ui/row {i:347}
execute if score @s sack.brown_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_concrete_powder matches 1.. run function sacks:ui/row {i:363}
execute if score @s sack.brown_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_concrete_slab matches 1.. run function sacks:ui/row {i:379}
execute if score @s sack.brown_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_concrete_stairs matches 1.. run function sacks:ui/row {i:395}
execute if score @s sack.brown_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_cushion matches 1.. run function sacks:ui/row {i:457}
execute if score @s sack.brown_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_dye matches 1.. run function sacks:ui/row {i:562}
execute if score @s sack.brown_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_egg matches 1.. run function sacks:ui/row {i:578}
execute if score @s sack.brown_egg matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_glazed_terracotta matches 1.. run function sacks:ui/row {i:668}
execute if score @s sack.brown_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_harness matches 1.. run function sacks:ui/row {i:729}
execute if score @s sack.brown_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_mushroom matches 1.. run function sacks:ui/row {i:864}
execute if score @s sack.brown_mushroom matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_mushroom_block matches 1.. run function sacks:ui/row {i:866}
execute if score @s sack.brown_mushroom_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_stained_glass matches 1.. run function sacks:ui/row {i:1220}
execute if score @s sack.brown_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_stained_glass_pane matches 1.. run function sacks:ui/row {i:1236}
execute if score @s sack.brown_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_terracotta matches 1.. run function sacks:ui/row {i:1304}
execute if score @s sack.brown_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_wool matches 1.. run function sacks:ui/row {i:1481}
execute if score @s sack.brown_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_wool_slab matches 1.. run function sacks:ui/row {i:1497}
execute if score @s sack.brown_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_wool_stairs matches 1.. run function sacks:ui/row {i:1513}
execute if score @s sack.brown_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brush matches 1.. run function sacks:ui/row {i:203}
execute if score @s sack.brush matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bubble_coral matches 1.. run function sacks:ui/row {i:204}
execute if score @s sack.bubble_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bubble_coral_block matches 1.. run function sacks:ui/row {i:205}
execute if score @s sack.bubble_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bubble_coral_fan matches 1.. run function sacks:ui/row {i:206}
execute if score @s sack.bubble_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bucket matches 1.. run function sacks:ui/row {i:207}
execute if score @s sack.bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.axolotl_bucket matches 1.. run function sacks:ui/row {i:124}
execute if score @s sack.axolotl_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cod_bucket matches 1.. run function sacks:ui/row {i:341}
execute if score @s sack.cod_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pufferfish_bucket matches 1.. run function sacks:ui/row {i:1073}
execute if score @s sack.pufferfish_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.salmon_bucket matches 1.. run function sacks:ui/row {i:1117}
execute if score @s sack.salmon_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_cube_bucket matches 1.. run function sacks:ui/row {i:1287}
execute if score @s sack.sulfur_cube_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tadpole_bucket matches 1.. run function sacks:ui/row {i:1297}
execute if score @s sack.tadpole_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tropical_fish_bucket matches 1.. run function sacks:ui/row {i:1344}
execute if score @s sack.tropical_fish_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bundle matches 1.. run function sacks:ui/row {i:211}
execute if score @s sack.bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_ancient_city_map matches 1.. run function sacks:ui/row {i:225}
execute if score @s sack.buried_ancient_city_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_mineshaft_map matches 1.. run function sacks:ui/row {i:226}
execute if score @s sack.buried_mineshaft_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_treasure_map matches 1.. run function sacks:ui/row {i:227}
execute if score @s sack.buried_treasure_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_trial_chambers_map matches 1.. run function sacks:ui/row {i:228}
execute if score @s sack.buried_trial_chambers_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.burn_pottery_sherd matches 1.. run function sacks:ui/row {i:229}
execute if score @s sack.burn_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bush matches 1.. run function sacks:ui/row {i:230}
execute if score @s sack.bush matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chain_command_block matches 1.. run function sacks:ui/row {i:284}
execute if score @s sack.chain_command_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chainmail_boots matches 1.. run function sacks:ui/row {i:285}
execute if score @s sack.chainmail_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_boat matches 1.. run function sacks:ui/row {i:178}
execute if score @s sack.cherry_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_chest_boat matches 1.. run function sacks:ui/row {i:292}
execute if score @s sack.cherry_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_button matches 1.. run function sacks:ui/row {i:234}
execute if score @s sack.cherry_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_bookshelf matches 1.. run function sacks:ui/row {i:303}
execute if score @s sack.chiseled_bookshelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_nether_bricks matches 1.. run function sacks:ui/row {i:307}
execute if score @s sack.chiseled_nether_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_polished_blackstone matches 1.. run function sacks:ui/row {i:308}
execute if score @s sack.chiseled_polished_blackstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_quartz_block matches 1.. run function sacks:ui/row {i:309}
execute if score @s sack.chiseled_quartz_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_resin_bricks matches 1.. run function sacks:ui/row {i:311}
execute if score @s sack.chiseled_resin_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_stone_bricks matches 1.. run function sacks:ui/row {i:313}
execute if score @s sack.chiseled_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_tuff_bricks matches 1.. run function sacks:ui/row {i:316}
execute if score @s sack.chiseled_tuff_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_brick_slab matches 1.. run function sacks:ui/row {i:320}
execute if score @s sack.cinnabar_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_brick_stairs matches 1.. run function sacks:ui/row {i:321}
execute if score @s sack.cinnabar_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_brick_wall matches 1.. run function sacks:ui/row {i:322}
execute if score @s sack.cinnabar_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_bricks matches 1.. run function sacks:ui/row {i:323}
execute if score @s sack.cinnabar_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cocoa_beans matches 1.. run function sacks:ui/row {i:75}
execute if score @s sack.cocoa_beans matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_bars matches 1.. run function sacks:ui/row {i:419}
execute if score @s sack.copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_boots matches 1.. run function sacks:ui/row {i:421}
execute if score @s sack.copper_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_bulb matches 1.. run function sacks:ui/row {i:422}
execute if score @s sack.copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_deepslate_bricks matches 1.. run function sacks:ui/row {i:444}
execute if score @s sack.cracked_deepslate_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_nether_bricks matches 1.. run function sacks:ui/row {i:446}
execute if score @s sack.cracked_nether_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_polished_blackstone_bricks matches 1.. run function sacks:ui/row {i:447}
execute if score @s sack.cracked_polished_blackstone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_stone_bricks matches 1.. run function sacks:ui/row {i:448}
execute if score @s sack.cracked_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_button matches 1.. run function sacks:ui/row {i:235}
execute if score @s sack.crimson_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_banner matches 1.. run function sacks:ui/row {i:132}
execute if score @s sack.cyan_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_bed matches 1.. run function sacks:ui/row {i:150}
execute if score @s sack.cyan_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_bundle matches 1.. run function sacks:ui/row {i:212}
execute if score @s sack.cyan_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_boat matches 1.. run function sacks:ui/row {i:179}
execute if score @s sack.dark_oak_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_chest_boat matches 1.. run function sacks:ui/row {i:293}
execute if score @s sack.dark_oak_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_button matches 1.. run function sacks:ui/row {i:236}
execute if score @s sack.dark_oak_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_brain_coral matches 1.. run function sacks:ui/row {i:485}
execute if score @s sack.dead_brain_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_brain_coral_block matches 1.. run function sacks:ui/row {i:486}
execute if score @s sack.dead_brain_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_brain_coral_fan matches 1.. run function sacks:ui/row {i:487}
execute if score @s sack.dead_brain_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_bubble_coral matches 1.. run function sacks:ui/row {i:488}
execute if score @s sack.dead_bubble_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_bubble_coral_block matches 1.. run function sacks:ui/row {i:489}
execute if score @s sack.dead_bubble_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_bubble_coral_fan matches 1.. run function sacks:ui/row {i:490}
execute if score @s sack.dead_bubble_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_bush matches 1.. run function sacks:ui/row {i:491}
execute if score @s sack.dead_bush matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_fire_coral_block matches 1.. run function sacks:ui/row {i:493}
execute if score @s sack.dead_fire_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_horn_coral_block matches 1.. run function sacks:ui/row {i:496}
execute if score @s sack.dead_horn_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_tube_coral_block matches 1.. run function sacks:ui/row {i:499}
execute if score @s sack.dead_tube_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_brick_slab matches 1.. run function sacks:ui/row {i:502}
execute if score @s sack.deepslate_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_brick_stairs matches 1.. run function sacks:ui/row {i:503}
execute if score @s sack.deepslate_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_brick_wall matches 1.. run function sacks:ui/row {i:504}
execute if score @s sack.deepslate_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_bricks matches 1.. run function sacks:ui/row {i:505}
execute if score @s sack.deepslate_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_boots matches 1.. run function sacks:ui/row {i:523}
execute if score @s sack.diamond_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dragon_breath matches 1.. run function sacks:ui/row {i:552}
execute if score @s sack.dragon_breath matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dried_kelp_block matches 1.. run function sacks:ui/row {i:557}
execute if score @s sack.dried_kelp_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.enchanted_book matches 1.. run function sacks:ui/row {i:582}
execute if score @s sack.enchanted_book matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.end_stone_brick_slab matches 1.. run function sacks:ui/row {i:587}
execute if score @s sack.end_stone_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.end_stone_brick_stairs matches 1.. run function sacks:ui/row {i:588}
execute if score @s sack.end_stone_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.end_stone_brick_wall matches 1.. run function sacks:ui/row {i:589}
execute if score @s sack.end_stone_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.end_stone_bricks matches 1.. run function sacks:ui/row {i:590}
execute if score @s sack.end_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_bars matches 1.. run function sacks:ui/row {i:597}
execute if score @s sack.exposed_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_bulb matches 1.. run function sacks:ui/row {i:598}
execute if score @s sack.exposed_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.field_masoned_banner_pattern matches 1.. run function sacks:ui/row {i:637}
execute if score @s sack.field_masoned_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.fire_coral_block matches 1.. run function sacks:ui/row {i:641}
execute if score @s sack.fire_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.firefly_bush matches 1.. run function sacks:ui/row {i:643}
execute if score @s sack.firefly_bush matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gilded_blackstone matches 1.. run function sacks:ui/row {i:663}
execute if score @s sack.gilded_blackstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glass_bottle matches 1.. run function sacks:ui/row {i:664}
execute if score @s sack.glass_bottle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glow_berries matches 1.. run function sacks:ui/row {i:684}
execute if score @s sack.glow_berries matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_boots matches 1.. run function sacks:ui/row {i:694}
execute if score @s sack.golden_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.grass_block matches 1.. run function sacks:ui/row {i:710}
execute if score @s sack.grass_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_banner matches 1.. run function sacks:ui/row {i:133}
execute if score @s sack.gray_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_bed matches 1.. run function sacks:ui/row {i:151}
execute if score @s sack.gray_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_bundle matches 1.. run function sacks:ui/row {i:213}
execute if score @s sack.gray_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_banner matches 1.. run function sacks:ui/row {i:134}
execute if score @s sack.green_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_bed matches 1.. run function sacks:ui/row {i:152}
execute if score @s sack.green_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_bundle matches 1.. run function sacks:ui/row {i:214}
execute if score @s sack.green_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.hay_block matches 1.. run function sacks:ui/row {i:743}
execute if score @s sack.hay_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.honey_block matches 1.. run function sacks:ui/row {i:749}
execute if score @s sack.honey_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.honey_bottle matches 1.. run function sacks:ui/row {i:750}
execute if score @s sack.honey_bottle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.honeycomb_block matches 1.. run function sacks:ui/row {i:752}
execute if score @s sack.honeycomb_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.horn_coral_block matches 1.. run function sacks:ui/row {i:756}
execute if score @s sack.horn_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_chiseled_stone_bricks matches 1.. run function sacks:ui/row {i:766}
execute if score @s sack.infested_chiseled_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_cracked_stone_bricks matches 1.. run function sacks:ui/row {i:768}
execute if score @s sack.infested_cracked_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_mossy_stone_bricks matches 1.. run function sacks:ui/row {i:770}
execute if score @s sack.infested_mossy_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_stone_bricks matches 1.. run function sacks:ui/row {i:772}
execute if score @s sack.infested_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_bars matches 1.. run function sacks:ui/row {i:774}
execute if score @s sack.iron_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_boots matches 1.. run function sacks:ui/row {i:776}
execute if score @s sack.iron_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_boat matches 1.. run function sacks:ui/row {i:180}
execute if score @s sack.jungle_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_chest_boat matches 1.. run function sacks:ui/row {i:294}
execute if score @s sack.jungle_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_button matches 1.. run function sacks:ui/row {i:237}
execute if score @s sack.jungle_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.large_amethyst_bud matches 1.. run function sacks:ui/row {i:798}
execute if score @s sack.large_amethyst_bud matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lava_bucket matches 1.. run function sacks:ui/row {i:800}
execute if score @s sack.lava_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.leather_boots matches 1.. run function sacks:ui/row {i:803}
execute if score @s sack.leather_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_banner matches 1.. run function sacks:ui/row {i:135}
execute if score @s sack.light_blue_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_bed matches 1.. run function sacks:ui/row {i:153}
execute if score @s sack.light_blue_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_bundle matches 1.. run function sacks:ui/row {i:215}
execute if score @s sack.light_blue_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_candle matches 1.. run function sacks:ui/row {i:254}
execute if score @s sack.light_blue_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_carpet matches 1.. run function sacks:ui/row {i:270}
execute if score @s sack.light_blue_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_concrete matches 1.. run function sacks:ui/row {i:351}
execute if score @s sack.light_blue_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_concrete_powder matches 1.. run function sacks:ui/row {i:367}
execute if score @s sack.light_blue_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_concrete_slab matches 1.. run function sacks:ui/row {i:383}
execute if score @s sack.light_blue_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_concrete_stairs matches 1.. run function sacks:ui/row {i:399}
execute if score @s sack.light_blue_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_cushion matches 1.. run function sacks:ui/row {i:461}
execute if score @s sack.light_blue_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_dye matches 1.. run function sacks:ui/row {i:566}
execute if score @s sack.light_blue_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_glazed_terracotta matches 1.. run function sacks:ui/row {i:672}
execute if score @s sack.light_blue_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_harness matches 1.. run function sacks:ui/row {i:733}
execute if score @s sack.light_blue_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_stained_glass matches 1.. run function sacks:ui/row {i:1224}
execute if score @s sack.light_blue_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_stained_glass_pane matches 1.. run function sacks:ui/row {i:1240}
execute if score @s sack.light_blue_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_terracotta matches 1.. run function sacks:ui/row {i:1308}
execute if score @s sack.light_blue_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_wool matches 1.. run function sacks:ui/row {i:1485}
execute if score @s sack.light_blue_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_wool_slab matches 1.. run function sacks:ui/row {i:1501}
execute if score @s sack.light_blue_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_wool_stairs matches 1.. run function sacks:ui/row {i:1517}
execute if score @s sack.light_blue_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_banner matches 1.. run function sacks:ui/row {i:136}
execute if score @s sack.light_gray_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_bed matches 1.. run function sacks:ui/row {i:154}
execute if score @s sack.light_gray_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_bundle matches 1.. run function sacks:ui/row {i:216}
execute if score @s sack.light_gray_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_banner matches 1.. run function sacks:ui/row {i:137}
execute if score @s sack.lime_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_bed matches 1.. run function sacks:ui/row {i:155}
execute if score @s sack.lime_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_bundle matches 1.. run function sacks:ui/row {i:217}
execute if score @s sack.lime_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_banner matches 1.. run function sacks:ui/row {i:138}
execute if score @s sack.magenta_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_bed matches 1.. run function sacks:ui/row {i:156}
execute if score @s sack.magenta_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_bundle matches 1.. run function sacks:ui/row {i:218}
execute if score @s sack.magenta_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magma_block matches 1.. run function sacks:ui/row {i:837}
execute if score @s sack.magma_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_boat matches 1.. run function sacks:ui/row {i:181}
execute if score @s sack.mangrove_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_chest_boat matches 1.. run function sacks:ui/row {i:295}
execute if score @s sack.mangrove_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_button matches 1.. run function sacks:ui/row {i:238}
execute if score @s sack.mangrove_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.medium_amethyst_bud matches 1.. run function sacks:ui/row {i:839}
execute if score @s sack.medium_amethyst_bud matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.milk_bucket matches 1.. run function sacks:ui/row {i:842}
execute if score @s sack.milk_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.moss_block matches 1.. run function sacks:ui/row {i:42}
execute if score @s sack.moss_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_stone_brick_slab matches 1.. run function sacks:ui/row {i:854}
execute if score @s sack.mossy_stone_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_stone_brick_stairs matches 1.. run function sacks:ui/row {i:855}
execute if score @s sack.mossy_stone_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_stone_brick_wall matches 1.. run function sacks:ui/row {i:856}
execute if score @s sack.mossy_stone_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_stone_bricks matches 1.. run function sacks:ui/row {i:857}
execute if score @s sack.mossy_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mud_brick_slab matches 1.. run function sacks:ui/row {i:859}
execute if score @s sack.mud_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mud_brick_stairs matches 1.. run function sacks:ui/row {i:860}
execute if score @s sack.mud_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mud_brick_wall matches 1.. run function sacks:ui/row {i:861}
execute if score @s sack.mud_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mud_bricks matches 1.. run function sacks:ui/row {i:862}
execute if score @s sack.mud_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick matches 1.. run function sacks:ui/row {i:896}
execute if score @s sack.nether_brick matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick_fence matches 1.. run function sacks:ui/row {i:897}
execute if score @s sack.nether_brick_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick_slab matches 1.. run function sacks:ui/row {i:898}
execute if score @s sack.nether_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick_stairs matches 1.. run function sacks:ui/row {i:900}
execute if score @s sack.nether_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick_wall matches 1.. run function sacks:ui/row {i:902}
execute if score @s sack.nether_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_bricks matches 1.. run function sacks:ui/row {i:904}
execute if score @s sack.nether_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_wart_block matches 1.. run function sacks:ui/row {i:910}
execute if score @s sack.nether_wart_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_boots matches 1.. run function sacks:ui/row {i:913}
execute if score @s sack.netherite_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.note_block matches 1.. run function sacks:ui/row {i:927}
execute if score @s sack.note_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_boat matches 1.. run function sacks:ui/row {i:182}
execute if score @s sack.oak_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_chest_boat matches 1.. run function sacks:ui/row {i:296}
execute if score @s sack.oak_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_button matches 1.. run function sacks:ui/row {i:239}
execute if score @s sack.oak_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ominous_bottle matches 1.. run function sacks:ui/row {i:933}
execute if score @s sack.ominous_bottle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_banner matches 1.. run function sacks:ui/row {i:139}
execute if score @s sack.orange_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_bed matches 1.. run function sacks:ui/row {i:157}
execute if score @s sack.orange_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_bundle matches 1.. run function sacks:ui/row {i:219}
execute if score @s sack.orange_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_bars matches 1.. run function sacks:ui/row {i:940}
execute if score @s sack.oxidized_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_bulb matches 1.. run function sacks:ui/row {i:941}
execute if score @s sack.oxidized_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_moss_block matches 1.. run function sacks:ui/row {i:957}
execute if score @s sack.pale_moss_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_boat matches 1.. run function sacks:ui/row {i:183}
execute if score @s sack.pale_oak_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_chest_boat matches 1.. run function sacks:ui/row {i:297}
execute if score @s sack.pale_oak_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_button matches 1.. run function sacks:ui/row {i:240}
execute if score @s sack.pale_oak_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_banner matches 1.. run function sacks:ui/row {i:140}
execute if score @s sack.pink_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_bed matches 1.. run function sacks:ui/row {i:158}
execute if score @s sack.pink_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_bundle matches 1.. run function sacks:ui/row {i:220}
execute if score @s sack.pink_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_basalt matches 1.. run function sacks:ui/row {i:988}
execute if score @s sack.polished_basalt matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone matches 1.. run function sacks:ui/row {i:989}
execute if score @s sack.polished_blackstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_brick_slab matches 1.. run function sacks:ui/row {i:990}
execute if score @s sack.polished_blackstone_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_brick_stairs matches 1.. run function sacks:ui/row {i:991}
execute if score @s sack.polished_blackstone_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_brick_wall matches 1.. run function sacks:ui/row {i:992}
execute if score @s sack.polished_blackstone_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_bricks matches 1.. run function sacks:ui/row {i:993}
execute if score @s sack.polished_blackstone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_button matches 1.. run function sacks:ui/row {i:994}
execute if score @s sack.polished_blackstone_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_pressure_plate matches 1.. run function sacks:ui/row {i:995}
execute if score @s sack.polished_blackstone_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_slab matches 1.. run function sacks:ui/row {i:996}
execute if score @s sack.polished_blackstone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_stairs matches 1.. run function sacks:ui/row {i:997}
execute if score @s sack.polished_blackstone_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_wall matches 1.. run function sacks:ui/row {i:998}
execute if score @s sack.polished_blackstone_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_boat matches 1.. run function sacks:ui/row {i:1021}
execute if score @s sack.poplar_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_chest_boat matches 1.. run function sacks:ui/row {i:1023}
execute if score @s sack.poplar_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_button matches 1.. run function sacks:ui/row {i:1022}
execute if score @s sack.poplar_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.powder_snow_bucket matches 1.. run function sacks:ui/row {i:1048}
execute if score @s sack.powder_snow_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_brick_slab matches 1.. run function sacks:ui/row {i:1063}
execute if score @s sack.prismarine_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_brick_stairs matches 1.. run function sacks:ui/row {i:1064}
execute if score @s sack.prismarine_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_bricks matches 1.. run function sacks:ui/row {i:1065}
execute if score @s sack.prismarine_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_banner matches 1.. run function sacks:ui/row {i:141}
execute if score @s sack.purple_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_bed matches 1.. run function sacks:ui/row {i:159}
execute if score @s sack.purple_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_bundle matches 1.. run function sacks:ui/row {i:221}
execute if score @s sack.purple_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purpur_block matches 1.. run function sacks:ui/row {i:1076}
execute if score @s sack.purpur_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.quartz_bricks matches 1.. run function sacks:ui/row {i:1082}
execute if score @s sack.quartz_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.beef matches 1.. run function sacks:ui/row {i:164}
execute if score @s sack.beef matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_banner matches 1.. run function sacks:ui/row {i:142}
execute if score @s sack.red_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_bed matches 1.. run function sacks:ui/row {i:160}
execute if score @s sack.red_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_bundle matches 1.. run function sacks:ui/row {i:222}
execute if score @s sack.red_bundle matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.rose_bush matches 1.. run function sacks:ui/row {i:1114}
execute if score @s sack.rose_bush matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.shulker_box matches 1.. run function sacks:ui/row {i:1157}
execute if score @s sack.shulker_box matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.slime_ball matches 1.. run function sacks:ui/row {i:88}
execute if score @s sack.slime_ball matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.slime_block matches 1.. run function sacks:ui/row {i:1187}
execute if score @s sack.slime_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.small_amethyst_bud matches 1.. run function sacks:ui/row {i:1188}
execute if score @s sack.small_amethyst_bud matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_basalt matches 1.. run function sacks:ui/row {i:1192}
execute if score @s sack.smooth_basalt matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_quartz matches 1.. run function sacks:ui/row {i:1193}
execute if score @s sack.smooth_quartz matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.snow_block matches 1.. run function sacks:ui/row {i:1207}
execute if score @s sack.snow_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spore_blossom matches 1.. run function sacks:ui/row {i:1216}
execute if score @s sack.spore_blossom matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_boat matches 1.. run function sacks:ui/row {i:184}
execute if score @s sack.spruce_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_chest_boat matches 1.. run function sacks:ui/row {i:298}
execute if score @s sack.spruce_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_button matches 1.. run function sacks:ui/row {i:241}
execute if score @s sack.spruce_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_brick_slab matches 1.. run function sacks:ui/row {i:1266}
execute if score @s sack.stone_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_brick_stairs matches 1.. run function sacks:ui/row {i:1267}
execute if score @s sack.stone_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_brick_wall matches 1.. run function sacks:ui/row {i:1268}
execute if score @s sack.stone_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_bricks matches 1.. run function sacks:ui/row {i:1269}
execute if score @s sack.stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_button matches 1.. run function sacks:ui/row {i:1270}
execute if score @s sack.stone_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.straw_bed matches 1.. run function sacks:ui/row {i:1280}
execute if score @s sack.straw_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_birch_log matches 1.. run function sacks:ui/row {i:827}
execute if score @s sack.stripped_birch_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_birch_wood matches 1.. run function sacks:ui/row {i:1464}
execute if score @s sack.stripped_birch_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_brick_slab matches 1.. run function sacks:ui/row {i:1283}
execute if score @s sack.sulfur_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_brick_stairs matches 1.. run function sacks:ui/row {i:1284}
execute if score @s sack.sulfur_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_brick_wall matches 1.. run function sacks:ui/row {i:1285}
execute if score @s sack.sulfur_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_bricks matches 1.. run function sacks:ui/row {i:1286}
execute if score @s sack.sulfur_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sweet_berries matches 1.. run function sacks:ui/row {i:76}
execute if score @s sack.sweet_berries matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tube_coral_block matches 1.. run function sacks:ui/row {i:1346}
execute if score @s sack.tube_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_brick_slab matches 1.. run function sacks:ui/row {i:1348}
execute if score @s sack.tuff_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_brick_stairs matches 1.. run function sacks:ui/row {i:1349}
execute if score @s sack.tuff_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_brick_wall matches 1.. run function sacks:ui/row {i:1350}
execute if score @s sack.tuff_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_bricks matches 1.. run function sacks:ui/row {i:1351}
execute if score @s sack.tuff_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_button matches 1.. run function sacks:ui/row {i:242}
execute if score @s sack.warped_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_wart_block matches 1.. run function sacks:ui/row {i:1368}
execute if score @s sack.warped_wart_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.water_bucket matches 1.. run function sacks:ui/row {i:1369}
execute if score @s sack.water_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_block matches 1.. run function sacks:ui/row {i:1372}
execute if score @s sack.waxed_copper_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_bars matches 1.. run function sacks:ui/row {i:1371}
execute if score @s sack.waxed_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_bulb matches 1.. run function sacks:ui/row {i:1373}
execute if score @s sack.waxed_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_bars matches 1.. run function sacks:ui/row {i:1386}
execute if score @s sack.waxed_exposed_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_bulb matches 1.. run function sacks:ui/row {i:1387}
execute if score @s sack.waxed_exposed_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_bars matches 1.. run function sacks:ui/row {i:1402}
execute if score @s sack.waxed_oxidized_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_bulb matches 1.. run function sacks:ui/row {i:1403}
execute if score @s sack.waxed_oxidized_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_bars matches 1.. run function sacks:ui/row {i:1417}
execute if score @s sack.waxed_weathered_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_bulb matches 1.. run function sacks:ui/row {i:1418}
execute if score @s sack.waxed_weathered_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_bars matches 1.. run function sacks:ui/row {i:1433}
execute if score @s sack.weathered_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_bulb matches 1.. run function sacks:ui/row {i:1434}
execute if score @s sack.weathered_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_banner matches 1.. run function sacks:ui/row {i:143}
execute if score @s sack.white_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_bed matches 1.. run function sacks:ui/row {i:161}
execute if score @s sack.white_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_bundle matches 1.. run function sacks:ui/row {i:223}
execute if score @s sack.white_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.written_book matches 1.. run function sacks:ui/row {i:1528}
execute if score @s sack.written_book matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_banner matches 1.. run function sacks:ui/row {i:144}
execute if score @s sack.yellow_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_bed matches 1.. run function sacks:ui/row {i:162}
execute if score @s sack.yellow_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_bundle matches 1.. run function sacks:ui/row {i:224}
execute if score @s sack.yellow_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with B.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
