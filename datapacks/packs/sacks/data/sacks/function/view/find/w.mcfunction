# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: W","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.acacia_chest_boat matches 1.. run function sacks:ui/row {i:295}
execute if score @s sack.acacia_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_wood matches 1.. run function sacks:ui/row {i:1481}
execute if score @s sack.acacia_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.andesite_wall matches 1.. run function sacks:ui/row {i:117}
execute if score @s sack.andesite_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_chest_raft matches 1.. run function sacks:ui/row {i:305}
execute if score @s sack.bamboo_chest_raft matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_chest_boat matches 1.. run function sacks:ui/row {i:296}
execute if score @s sack.birch_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_wood matches 1.. run function sacks:ui/row {i:1482}
execute if score @s sack.birch_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_wool matches 1.. run function sacks:ui/row {i:1506}
execute if score @s sack.black_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_wool_slab matches 1.. run function sacks:ui/row {i:1522}
execute if score @s sack.black_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_wool_stairs matches 1.. run function sacks:ui/row {i:1538}
execute if score @s sack.black_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blackstone_wall matches 1.. run function sacks:ui/row {i:171}
execute if score @s sack.blackstone_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_wool matches 1.. run function sacks:ui/row {i:1507}
execute if score @s sack.blue_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_wool_slab matches 1.. run function sacks:ui/row {i:1523}
execute if score @s sack.blue_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_wool_stairs matches 1.. run function sacks:ui/row {i:1539}
execute if score @s sack.blue_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brick_wall matches 1.. run function sacks:ui/row {i:201}
execute if score @s sack.brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_wool matches 1.. run function sacks:ui/row {i:1508}
execute if score @s sack.brown_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_wool_slab matches 1.. run function sacks:ui/row {i:1524}
execute if score @s sack.brown_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_wool_stairs matches 1.. run function sacks:ui/row {i:1540}
execute if score @s sack.brown_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.calcite_wall matches 1.. run function sacks:ui/row {i:249}
execute if score @s sack.calcite_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_chest_boat matches 1.. run function sacks:ui/row {i:297}
execute if score @s sack.cherry_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_wood matches 1.. run function sacks:ui/row {i:1483}
execute if score @s sack.cherry_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_brick_wall matches 1.. run function sacks:ui/row {i:329}
execute if score @s sack.cinnabar_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_wall matches 1.. run function sacks:ui/row {i:333}
execute if score @s sack.cinnabar_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cobbled_deepslate_wall matches 1.. run function sacks:ui/row {i:342}
execute if score @s sack.cobbled_deepslate_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cobblestone_wall matches 1.. run function sacks:ui/row {i:345}
execute if score @s sack.cobblestone_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_wool matches 1.. run function sacks:ui/row {i:1509}
execute if score @s sack.cyan_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_wool_slab matches 1.. run function sacks:ui/row {i:1525}
execute if score @s sack.cyan_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_wool_stairs matches 1.. run function sacks:ui/row {i:1541}
execute if score @s sack.cyan_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_chest_boat matches 1.. run function sacks:ui/row {i:298}
execute if score @s sack.dark_oak_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_wood matches 1.. run function sacks:ui/row {i:1484}
execute if score @s sack.dark_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_brick_wall matches 1.. run function sacks:ui/row {i:511}
execute if score @s sack.deepslate_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_tile_wall matches 1.. run function sacks:ui/row {i:523}
execute if score @s sack.deepslate_tile_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diorite_wall matches 1.. run function sacks:ui/row {i:544}
execute if score @s sack.diorite_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.end_stone_brick_wall matches 1.. run function sacks:ui/row {i:596}
execute if score @s sack.end_stone_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.granite_wall matches 1.. run function sacks:ui/row {i:716}
execute if score @s sack.granite_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_wool matches 1.. run function sacks:ui/row {i:1510}
execute if score @s sack.gray_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_wool_slab matches 1.. run function sacks:ui/row {i:1526}
execute if score @s sack.gray_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_wool_stairs matches 1.. run function sacks:ui/row {i:1542}
execute if score @s sack.gray_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_wool matches 1.. run function sacks:ui/row {i:1511}
execute if score @s sack.green_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_wool_slab matches 1.. run function sacks:ui/row {i:1527}
execute if score @s sack.green_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_wool_stairs matches 1.. run function sacks:ui/row {i:1543}
execute if score @s sack.green_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.heavy_weighted_pressure_plate matches 1.. run function sacks:ui/row {i:755}
execute if score @s sack.heavy_weighted_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_chest_boat matches 1.. run function sacks:ui/row {i:299}
execute if score @s sack.jungle_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_wood matches 1.. run function sacks:ui/row {i:1485}
execute if score @s sack.jungle_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_wool matches 1.. run function sacks:ui/row {i:1512}
execute if score @s sack.light_blue_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_wool_slab matches 1.. run function sacks:ui/row {i:1528}
execute if score @s sack.light_blue_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_wool_stairs matches 1.. run function sacks:ui/row {i:1544}
execute if score @s sack.light_blue_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_wool matches 1.. run function sacks:ui/row {i:1513}
execute if score @s sack.light_gray_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_wool_slab matches 1.. run function sacks:ui/row {i:1529}
execute if score @s sack.light_gray_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_wool_stairs matches 1.. run function sacks:ui/row {i:1545}
execute if score @s sack.light_gray_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_weighted_pressure_plate matches 1.. run function sacks:ui/row {i:829}
execute if score @s sack.light_weighted_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_wool matches 1.. run function sacks:ui/row {i:1514}
execute if score @s sack.lime_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_wool_slab matches 1.. run function sacks:ui/row {i:1530}
execute if score @s sack.lime_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_wool_stairs matches 1.. run function sacks:ui/row {i:1546}
execute if score @s sack.lime_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_wool matches 1.. run function sacks:ui/row {i:1515}
execute if score @s sack.magenta_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_wool_slab matches 1.. run function sacks:ui/row {i:1531}
execute if score @s sack.magenta_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_wool_stairs matches 1.. run function sacks:ui/row {i:1547}
execute if score @s sack.magenta_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_chest_boat matches 1.. run function sacks:ui/row {i:300}
execute if score @s sack.mangrove_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_wood matches 1.. run function sacks:ui/row {i:1486}
execute if score @s sack.mangrove_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chest_minecart matches 1.. run function sacks:ui/row {i:304}
execute if score @s sack.chest_minecart matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.furnace_minecart matches 1.. run function sacks:ui/row {i:668}
execute if score @s sack.furnace_minecart matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.hopper_minecart matches 1.. run function sacks:ui/row {i:761}
execute if score @s sack.hopper_minecart matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tnt_minecart matches 1.. run function sacks:ui/row {i:1349}
execute if score @s sack.tnt_minecart matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_cobblestone_wall matches 1.. run function sacks:ui/row {i:863}
execute if score @s sack.mossy_cobblestone_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_stone_brick_wall matches 1.. run function sacks:ui/row {i:866}
execute if score @s sack.mossy_stone_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mud_brick_wall matches 1.. run function sacks:ui/row {i:871}
execute if score @s sack.mud_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick_wall matches 1.. run function sacks:ui/row {i:913}
execute if score @s sack.nether_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_wart matches 1.. run function sacks:ui/row {i:103}
execute if score @s sack.nether_wart matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_wart_block matches 1.. run function sacks:ui/row {i:921}
execute if score @s sack.nether_wart_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_chest_boat matches 1.. run function sacks:ui/row {i:301}
execute if score @s sack.oak_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_wood matches 1.. run function sacks:ui/row {i:1487}
execute if score @s sack.oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_wool matches 1.. run function sacks:ui/row {i:1516}
execute if score @s sack.orange_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_wool_slab matches 1.. run function sacks:ui/row {i:1532}
execute if score @s sack.orange_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_wool_stairs matches 1.. run function sacks:ui/row {i:1548}
execute if score @s sack.orange_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.packed_ice_brick_wall matches 1.. run function sacks:ui/row {i:967}
execute if score @s sack.packed_ice_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_chest_boat matches 1.. run function sacks:ui/row {i:302}
execute if score @s sack.pale_oak_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_wood matches 1.. run function sacks:ui/row {i:1488}
execute if score @s sack.pale_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_wool matches 1.. run function sacks:ui/row {i:1517}
execute if score @s sack.pink_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_wool_slab matches 1.. run function sacks:ui/row {i:1533}
execute if score @s sack.pink_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_wool_stairs matches 1.. run function sacks:ui/row {i:1549}
execute if score @s sack.pink_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_brick_wall matches 1.. run function sacks:ui/row {i:1007}
execute if score @s sack.polished_blackstone_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_wall matches 1.. run function sacks:ui/row {i:1013}
execute if score @s sack.polished_blackstone_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_calcite_brick_wall matches 1.. run function sacks:ui/row {i:1017}
execute if score @s sack.polished_calcite_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_calcite_wall matches 1.. run function sacks:ui/row {i:1021}
execute if score @s sack.polished_calcite_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_cinnabar_wall matches 1.. run function sacks:ui/row {i:1025}
execute if score @s sack.polished_cinnabar_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_deepslate_wall matches 1.. run function sacks:ui/row {i:1029}
execute if score @s sack.polished_deepslate_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_sulfur_wall matches 1.. run function sacks:ui/row {i:1039}
execute if score @s sack.polished_sulfur_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_tuff_wall matches 1.. run function sacks:ui/row {i:1043}
execute if score @s sack.polished_tuff_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_chest_boat matches 1.. run function sacks:ui/row {i:1046}
execute if score @s sack.poplar_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_wood matches 1.. run function sacks:ui/row {i:1064}
execute if score @s sack.poplar_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_wall matches 1.. run function sacks:ui/row {i:1093}
execute if score @s sack.prismarine_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_wool matches 1.. run function sacks:ui/row {i:1518}
execute if score @s sack.purple_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_wool_slab matches 1.. run function sacks:ui/row {i:1534}
execute if score @s sack.purple_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_wool_stairs matches 1.. run function sacks:ui/row {i:1550}
execute if score @s sack.purple_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_nether_brick_wall matches 1.. run function sacks:ui/row {i:914}
execute if score @s sack.red_nether_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_sandstone_wall matches 1.. run function sacks:ui/row {i:1145}
execute if score @s sack.red_sandstone_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_wool matches 1.. run function sacks:ui/row {i:1519}
execute if score @s sack.red_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_wool_slab matches 1.. run function sacks:ui/row {i:1535}
execute if score @s sack.red_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_wool_stairs matches 1.. run function sacks:ui/row {i:1551}
execute if score @s sack.red_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.resin_brick_wall matches 1.. run function sacks:ui/row {i:1129}
execute if score @s sack.resin_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sandstone_wall matches 1.. run function sacks:ui/row {i:1146}
execute if score @s sack.sandstone_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.snow_brick_wall matches 1.. run function sacks:ui/row {i:1233}
execute if score @s sack.snow_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_chest_boat matches 1.. run function sacks:ui/row {i:303}
execute if score @s sack.spruce_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_wood matches 1.. run function sacks:ui/row {i:1489}
execute if score @s sack.spruce_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_brick_wall matches 1.. run function sacks:ui/row {i:1295}
execute if score @s sack.stone_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_acacia_wood matches 1.. run function sacks:ui/row {i:1490}
execute if score @s sack.stripped_acacia_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_birch_wood matches 1.. run function sacks:ui/row {i:1491}
execute if score @s sack.stripped_birch_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_cherry_wood matches 1.. run function sacks:ui/row {i:1492}
execute if score @s sack.stripped_cherry_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_dark_oak_wood matches 1.. run function sacks:ui/row {i:1493}
execute if score @s sack.stripped_dark_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_jungle_wood matches 1.. run function sacks:ui/row {i:1494}
execute if score @s sack.stripped_jungle_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_mangrove_wood matches 1.. run function sacks:ui/row {i:1495}
execute if score @s sack.stripped_mangrove_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_oak_wood matches 1.. run function sacks:ui/row {i:1496}
execute if score @s sack.stripped_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_pale_oak_wood matches 1.. run function sacks:ui/row {i:1497}
execute if score @s sack.stripped_pale_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_poplar_wood matches 1.. run function sacks:ui/row {i:1065}
execute if score @s sack.stripped_poplar_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_spruce_wood matches 1.. run function sacks:ui/row {i:1498}
execute if score @s sack.stripped_spruce_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_warped_hyphae matches 1.. run function sacks:ui/row {i:769}
execute if score @s sack.stripped_warped_hyphae matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_warped_stem matches 1.. run function sacks:ui/row {i:1290}
execute if score @s sack.stripped_warped_stem matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_brick_wall matches 1.. run function sacks:ui/row {i:1312}
execute if score @s sack.sulfur_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_wall matches 1.. run function sacks:ui/row {i:1318}
execute if score @s sack.sulfur_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_brick_wall matches 1.. run function sacks:ui/row {i:1377}
execute if score @s sack.tuff_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_wall matches 1.. run function sacks:ui/row {i:1381}
execute if score @s sack.tuff_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warm_ocean_ruins_map matches 1.. run function sacks:ui/row {i:1394}
execute if score @s sack.warm_ocean_ruins_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_button matches 1.. run function sacks:ui/row {i:243}
execute if score @s sack.warped_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_door matches 1.. run function sacks:ui/row {i:558}
execute if score @s sack.warped_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_fence matches 1.. run function sacks:ui/row {i:629}
execute if score @s sack.warped_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_fence_gate matches 1.. run function sacks:ui/row {i:641}
execute if score @s sack.warped_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_fungus matches 1.. run function sacks:ui/row {i:665}
execute if score @s sack.warped_fungus matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_fungus_on_a_stick matches 1.. run function sacks:ui/row {i:666}
execute if score @s sack.warped_fungus_on_a_stick matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_hanging_sign matches 1.. run function sacks:ui/row {i:733}
execute if score @s sack.warped_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_hyphae matches 1.. run function sacks:ui/row {i:770}
execute if score @s sack.warped_hyphae matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_nylium matches 1.. run function sacks:ui/row {i:940}
execute if score @s sack.warped_nylium matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_planks matches 1.. run function sacks:ui/row {i:995}
execute if score @s sack.warped_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_pressure_plate matches 1.. run function sacks:ui/row {i:1084}
execute if score @s sack.warped_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_roots matches 1.. run function sacks:ui/row {i:1136}
execute if score @s sack.warped_roots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_shelf matches 1.. run function sacks:ui/row {i:1173}
execute if score @s sack.warped_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_sign matches 1.. run function sacks:ui/row {i:1193}
execute if score @s sack.warped_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_slab matches 1.. run function sacks:ui/row {i:1209}
execute if score @s sack.warped_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_stairs matches 1.. run function sacks:ui/row {i:1288}
execute if score @s sack.warped_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_stem matches 1.. run function sacks:ui/row {i:105}
execute if score @s sack.warped_stem matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_trapdoor matches 1.. run function sacks:ui/row {i:1365}
execute if score @s sack.warped_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_wart_block matches 1.. run function sacks:ui/row {i:1395}
execute if score @s sack.warped_wart_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.water_bucket matches 1.. run function sacks:ui/row {i:1396}
execute if score @s sack.water_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_block matches 1.. run function sacks:ui/row {i:1399}
execute if score @s sack.waxed_copper_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_chiseled_copper matches 1.. run function sacks:ui/row {i:1397}
execute if score @s sack.waxed_chiseled_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_bars matches 1.. run function sacks:ui/row {i:1398}
execute if score @s sack.waxed_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_bulb matches 1.. run function sacks:ui/row {i:1400}
execute if score @s sack.waxed_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_chain matches 1.. run function sacks:ui/row {i:1401}
execute if score @s sack.waxed_copper_chain matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_chest matches 1.. run function sacks:ui/row {i:1402}
execute if score @s sack.waxed_copper_chest matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_door matches 1.. run function sacks:ui/row {i:1403}
execute if score @s sack.waxed_copper_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_golem_statue matches 1.. run function sacks:ui/row {i:1404}
execute if score @s sack.waxed_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_grate matches 1.. run function sacks:ui/row {i:1405}
execute if score @s sack.waxed_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_lantern matches 1.. run function sacks:ui/row {i:1406}
execute if score @s sack.waxed_copper_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_trapdoor matches 1.. run function sacks:ui/row {i:1407}
execute if score @s sack.waxed_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_cut_copper matches 1.. run function sacks:ui/row {i:1408}
execute if score @s sack.waxed_cut_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_cut_copper_slab matches 1.. run function sacks:ui/row {i:1409}
execute if score @s sack.waxed_cut_copper_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1410}
execute if score @s sack.waxed_cut_copper_stairs matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.waxed_lightning_rod matches 1.. run function sacks:ui/row {i:1426}
execute if score @s sack.waxed_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_chiseled_copper matches 1.. run function sacks:ui/row {i:1427}
execute if score @s sack.waxed_oxidized_chiseled_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper matches 1.. run function sacks:ui/row {i:1428}
execute if score @s sack.waxed_oxidized_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_bars matches 1.. run function sacks:ui/row {i:1429}
execute if score @s sack.waxed_oxidized_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_bulb matches 1.. run function sacks:ui/row {i:1430}
execute if score @s sack.waxed_oxidized_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_chain matches 1.. run function sacks:ui/row {i:1431}
execute if score @s sack.waxed_oxidized_copper_chain matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_chest matches 1.. run function sacks:ui/row {i:1432}
execute if score @s sack.waxed_oxidized_copper_chest matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_door matches 1.. run function sacks:ui/row {i:1433}
execute if score @s sack.waxed_oxidized_copper_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_golem_statue matches 1.. run function sacks:ui/row {i:1434}
execute if score @s sack.waxed_oxidized_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_grate matches 1.. run function sacks:ui/row {i:1435}
execute if score @s sack.waxed_oxidized_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_lantern matches 1.. run function sacks:ui/row {i:1436}
execute if score @s sack.waxed_oxidized_copper_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_trapdoor matches 1.. run function sacks:ui/row {i:1437}
execute if score @s sack.waxed_oxidized_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_cut_copper matches 1.. run function sacks:ui/row {i:1438}
execute if score @s sack.waxed_oxidized_cut_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_cut_copper_slab matches 1.. run function sacks:ui/row {i:1439}
execute if score @s sack.waxed_oxidized_cut_copper_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1440}
execute if score @s sack.waxed_oxidized_cut_copper_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_lightning_rod matches 1.. run function sacks:ui/row {i:1441}
execute if score @s sack.waxed_oxidized_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_chiseled_copper matches 1.. run function sacks:ui/row {i:1442}
execute if score @s sack.waxed_weathered_chiseled_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper matches 1.. run function sacks:ui/row {i:1443}
execute if score @s sack.waxed_weathered_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_bars matches 1.. run function sacks:ui/row {i:1444}
execute if score @s sack.waxed_weathered_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_bulb matches 1.. run function sacks:ui/row {i:1445}
execute if score @s sack.waxed_weathered_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_chain matches 1.. run function sacks:ui/row {i:1446}
execute if score @s sack.waxed_weathered_copper_chain matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_chest matches 1.. run function sacks:ui/row {i:1447}
execute if score @s sack.waxed_weathered_copper_chest matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_door matches 1.. run function sacks:ui/row {i:1448}
execute if score @s sack.waxed_weathered_copper_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_golem_statue matches 1.. run function sacks:ui/row {i:1449}
execute if score @s sack.waxed_weathered_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_grate matches 1.. run function sacks:ui/row {i:1450}
execute if score @s sack.waxed_weathered_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_lantern matches 1.. run function sacks:ui/row {i:1451}
execute if score @s sack.waxed_weathered_copper_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_trapdoor matches 1.. run function sacks:ui/row {i:1452}
execute if score @s sack.waxed_weathered_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_cut_copper matches 1.. run function sacks:ui/row {i:1453}
execute if score @s sack.waxed_weathered_cut_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_cut_copper_slab matches 1.. run function sacks:ui/row {i:1454}
execute if score @s sack.waxed_weathered_cut_copper_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1455}
execute if score @s sack.waxed_weathered_cut_copper_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_lightning_rod matches 1.. run function sacks:ui/row {i:1456}
execute if score @s sack.waxed_weathered_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_chiseled_copper matches 1.. run function sacks:ui/row {i:1458}
execute if score @s sack.weathered_chiseled_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper matches 1.. run function sacks:ui/row {i:1459}
execute if score @s sack.weathered_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_bars matches 1.. run function sacks:ui/row {i:1460}
execute if score @s sack.weathered_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_bulb matches 1.. run function sacks:ui/row {i:1461}
execute if score @s sack.weathered_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_chain matches 1.. run function sacks:ui/row {i:1462}
execute if score @s sack.weathered_copper_chain matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_chest matches 1.. run function sacks:ui/row {i:1463}
execute if score @s sack.weathered_copper_chest matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_door matches 1.. run function sacks:ui/row {i:1464}
execute if score @s sack.weathered_copper_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_golem_statue matches 1.. run function sacks:ui/row {i:1465}
execute if score @s sack.weathered_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_grate matches 1.. run function sacks:ui/row {i:1466}
execute if score @s sack.weathered_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_lantern matches 1.. run function sacks:ui/row {i:1467}
execute if score @s sack.weathered_copper_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_trapdoor matches 1.. run function sacks:ui/row {i:1468}
execute if score @s sack.weathered_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_cut_copper matches 1.. run function sacks:ui/row {i:1469}
execute if score @s sack.weathered_cut_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_cut_copper_slab matches 1.. run function sacks:ui/row {i:1470}
execute if score @s sack.weathered_cut_copper_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1471}
execute if score @s sack.weathered_cut_copper_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_lightning_rod matches 1.. run function sacks:ui/row {i:1472}
execute if score @s sack.weathered_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weeping_vines matches 1.. run function sacks:ui/row {i:1473}
execute if score @s sack.weeping_vines matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wet_sponge matches 1.. run function sacks:ui/row {i:1474}
execute if score @s sack.wet_sponge matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wheat matches 1.. run function sacks:ui/row {i:65}
execute if score @s sack.wheat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wheat_seeds matches 1.. run function sacks:ui/row {i:66}
execute if score @s sack.wheat_seeds matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_banner matches 1.. run function sacks:ui/row {i:143}
execute if score @s sack.white_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_bed matches 1.. run function sacks:ui/row {i:161}
execute if score @s sack.white_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_bundle matches 1.. run function sacks:ui/row {i:224}
execute if score @s sack.white_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_candle matches 1.. run function sacks:ui/row {i:267}
execute if score @s sack.white_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_carpet matches 1.. run function sacks:ui/row {i:283}
execute if score @s sack.white_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_concrete matches 1.. run function sacks:ui/row {i:366}
execute if score @s sack.white_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_concrete_powder matches 1.. run function sacks:ui/row {i:382}
execute if score @s sack.white_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_concrete_slab matches 1.. run function sacks:ui/row {i:398}
execute if score @s sack.white_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_concrete_stairs matches 1.. run function sacks:ui/row {i:414}
execute if score @s sack.white_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_cushion matches 1.. run function sacks:ui/row {i:476}
execute if score @s sack.white_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_dye matches 1.. run function sacks:ui/row {i:581}
execute if score @s sack.white_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_glazed_terracotta matches 1.. run function sacks:ui/row {i:687}
execute if score @s sack.white_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_harness matches 1.. run function sacks:ui/row {i:748}
execute if score @s sack.white_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_stained_glass matches 1.. run function sacks:ui/row {i:1259}
execute if score @s sack.white_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_stained_glass_pane matches 1.. run function sacks:ui/row {i:1275}
execute if score @s sack.white_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_terracotta matches 1.. run function sacks:ui/row {i:1343}
execute if score @s sack.white_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_tulip matches 1.. run function sacks:ui/row {i:1385}
execute if score @s sack.white_tulip matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_wool matches 1.. run function sacks:ui/row {i:1520}
execute if score @s sack.white_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_wool_slab matches 1.. run function sacks:ui/row {i:1536}
execute if score @s sack.white_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_wool_stairs matches 1.. run function sacks:ui/row {i:1552}
execute if score @s sack.white_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wildflowers matches 1.. run function sacks:ui/row {i:1476}
execute if score @s sack.wildflowers matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wind_charge matches 1.. run function sacks:ui/row {i:1477}
execute if score @s sack.wind_charge matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wither_rose matches 1.. run function sacks:ui/row {i:1478}
execute if score @s sack.wither_rose matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wither_skeleton_skull matches 1.. run function sacks:ui/row {i:1479}
execute if score @s sack.wither_skeleton_skull matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wolf_armor matches 1.. run function sacks:ui/row {i:1480}
execute if score @s sack.wolf_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wooden_axe matches 1.. run function sacks:ui/row {i:1499}
execute if score @s sack.wooden_axe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wooden_hoe matches 1.. run function sacks:ui/row {i:1500}
execute if score @s sack.wooden_hoe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wooden_pickaxe matches 1.. run function sacks:ui/row {i:1501}
execute if score @s sack.wooden_pickaxe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wooden_shovel matches 1.. run function sacks:ui/row {i:1502}
execute if score @s sack.wooden_shovel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wooden_spear matches 1.. run function sacks:ui/row {i:1503}
execute if score @s sack.wooden_spear matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wooden_sword matches 1.. run function sacks:ui/row {i:1504}
execute if score @s sack.wooden_sword matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.woodland_mansion_map matches 1.. run function sacks:ui/row {i:1505}
execute if score @s sack.woodland_mansion_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.written_book matches 1.. run function sacks:ui/row {i:1555}
execute if score @s sack.written_book matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_wool matches 1.. run function sacks:ui/row {i:1521}
execute if score @s sack.yellow_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_wool_slab matches 1.. run function sacks:ui/row {i:1537}
execute if score @s sack.yellow_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_wool_stairs matches 1.. run function sacks:ui/row {i:1553}
execute if score @s sack.yellow_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with W.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
