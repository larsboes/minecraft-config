# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: T","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.acacia_trapdoor matches 1.. run function sacks:ui/row {i:1354}
execute if score @s sack.acacia_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_trapdoor matches 1.. run function sacks:ui/row {i:1355}
execute if score @s sack.bamboo_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_trapdoor matches 1.. run function sacks:ui/row {i:1356}
execute if score @s sack.birch_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_glazed_terracotta matches 1.. run function sacks:ui/row {i:673}
execute if score @s sack.black_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_terracotta matches 1.. run function sacks:ui/row {i:1329}
execute if score @s sack.black_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_glazed_terracotta matches 1.. run function sacks:ui/row {i:674}
execute if score @s sack.blue_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_terracotta matches 1.. run function sacks:ui/row {i:1330}
execute if score @s sack.blue_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_glazed_terracotta matches 1.. run function sacks:ui/row {i:675}
execute if score @s sack.brown_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_terracotta matches 1.. run function sacks:ui/row {i:1331}
execute if score @s sack.brown_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tadpole_bucket matches 1.. run function sacks:ui/row {i:1324}
execute if score @s sack.tadpole_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tropical_fish_bucket matches 1.. run function sacks:ui/row {i:1371}
execute if score @s sack.tropical_fish_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_treasure_map matches 1.. run function sacks:ui/row {i:228}
execute if score @s sack.buried_treasure_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_trial_chambers_map matches 1.. run function sacks:ui/row {i:229}
execute if score @s sack.buried_trial_chambers_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cartography_table matches 1.. run function sacks:ui/row {i:286}
execute if score @s sack.cartography_table matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_trapdoor matches 1.. run function sacks:ui/row {i:1357}
execute if score @s sack.cherry_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_tuff matches 1.. run function sacks:ui/row {i:322}
execute if score @s sack.chiseled_tuff matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_tuff_bricks matches 1.. run function sacks:ui/row {i:323}
execute if score @s sack.chiseled_tuff_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_torch matches 1.. run function sacks:ui/row {i:448}
execute if score @s sack.copper_torch matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_trapdoor matches 1.. run function sacks:ui/row {i:449}
execute if score @s sack.copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_deepslate_tiles matches 1.. run function sacks:ui/row {i:452}
execute if score @s sack.cracked_deepslate_tiles matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crafting_table matches 1.. run function sacks:ui/row {i:457}
execute if score @s sack.crafting_table matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_trapdoor matches 1.. run function sacks:ui/row {i:1358}
execute if score @s sack.crimson_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_glazed_terracotta matches 1.. run function sacks:ui/row {i:676}
execute if score @s sack.cyan_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_terracotta matches 1.. run function sacks:ui/row {i:1332}
execute if score @s sack.cyan_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_trapdoor matches 1.. run function sacks:ui/row {i:1359}
execute if score @s sack.dark_oak_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_tube_coral matches 1.. run function sacks:ui/row {i:505}
execute if score @s sack.dead_tube_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_tube_coral_block matches 1.. run function sacks:ui/row {i:506}
execute if score @s sack.dead_tube_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_tube_coral_fan matches 1.. run function sacks:ui/row {i:507}
execute if score @s sack.dead_tube_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_tile_slab matches 1.. run function sacks:ui/row {i:521}
execute if score @s sack.deepslate_tile_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_tile_stairs matches 1.. run function sacks:ui/row {i:522}
execute if score @s sack.deepslate_tile_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_tile_wall matches 1.. run function sacks:ui/row {i:523}
execute if score @s sack.deepslate_tile_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_tiles matches 1.. run function sacks:ui/row {i:524}
execute if score @s sack.deepslate_tiles matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.enchanting_table matches 1.. run function sacks:ui/row {i:591}
execute if score @s sack.enchanting_table matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_trapdoor matches 1.. run function sacks:ui/row {i:612}
execute if score @s sack.exposed_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.fletching_table matches 1.. run function sacks:ui/row {i:654}
execute if score @s sack.fletching_table matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ghast_tear matches 1.. run function sacks:ui/row {i:669}
execute if score @s sack.ghast_tear matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_glazed_terracotta matches 1.. run function sacks:ui/row {i:677}
execute if score @s sack.gray_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_terracotta matches 1.. run function sacks:ui/row {i:1333}
execute if score @s sack.gray_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_glazed_terracotta matches 1.. run function sacks:ui/row {i:678}
execute if score @s sack.green_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_terracotta matches 1.. run function sacks:ui/row {i:1334}
execute if score @s sack.green_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.heart_of_the_sea matches 1.. run function sacks:ui/row {i:751}
execute if score @s sack.heart_of_the_sea matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_trapdoor matches 1.. run function sacks:ui/row {i:800}
execute if score @s sack.iron_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_trapdoor matches 1.. run function sacks:ui/row {i:1360}
execute if score @s sack.jungle_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.leather_chestplate matches 1.. run function sacks:ui/row {i:814}
execute if score @s sack.leather_chestplate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_glazed_terracotta matches 1.. run function sacks:ui/row {i:679}
execute if score @s sack.light_blue_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_terracotta matches 1.. run function sacks:ui/row {i:1335}
execute if score @s sack.light_blue_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_glazed_terracotta matches 1.. run function sacks:ui/row {i:680}
execute if score @s sack.light_gray_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_terracotta matches 1.. run function sacks:ui/row {i:1336}
execute if score @s sack.light_gray_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lily_of_the_valley matches 1.. run function sacks:ui/row {i:832}
execute if score @s sack.lily_of_the_valley matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_glazed_terracotta matches 1.. run function sacks:ui/row {i:681}
execute if score @s sack.lime_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_terracotta matches 1.. run function sacks:ui/row {i:1337}
execute if score @s sack.lime_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_glazed_terracotta matches 1.. run function sacks:ui/row {i:682}
execute if score @s sack.magenta_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_terracotta matches 1.. run function sacks:ui/row {i:1338}
execute if score @s sack.magenta_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_trapdoor matches 1.. run function sacks:ui/row {i:1361}
execute if score @s sack.mangrove_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tnt_minecart matches 1.. run function sacks:ui/row {i:1349}
execute if score @s sack.tnt_minecart matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.name_tag matches 1.. run function sacks:ui/row {i:905}
execute if score @s sack.name_tag matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_trapdoor matches 1.. run function sacks:ui/row {i:1362}
execute if score @s sack.oak_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ominous_trial_key matches 1.. run function sacks:ui/row {i:945}
execute if score @s sack.ominous_trial_key matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_glazed_terracotta matches 1.. run function sacks:ui/row {i:683}
execute if score @s sack.orange_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_terracotta matches 1.. run function sacks:ui/row {i:1339}
execute if score @s sack.orange_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_tulip matches 1.. run function sacks:ui/row {i:1382}
execute if score @s sack.orange_tulip matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_trapdoor matches 1.. run function sacks:ui/row {i:959}
execute if score @s sack.oxidized_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_trapdoor matches 1.. run function sacks:ui/row {i:1363}
execute if score @s sack.pale_oak_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_glazed_terracotta matches 1.. run function sacks:ui/row {i:684}
execute if score @s sack.pink_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_terracotta matches 1.. run function sacks:ui/row {i:1340}
execute if score @s sack.pink_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_tulip matches 1.. run function sacks:ui/row {i:1383}
execute if score @s sack.pink_tulip matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_tuff matches 1.. run function sacks:ui/row {i:1040}
execute if score @s sack.polished_tuff matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_tuff_slab matches 1.. run function sacks:ui/row {i:1041}
execute if score @s sack.polished_tuff_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_tuff_stairs matches 1.. run function sacks:ui/row {i:1042}
execute if score @s sack.polished_tuff_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_tuff_wall matches 1.. run function sacks:ui/row {i:1043}
execute if score @s sack.polished_tuff_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_trapdoor matches 1.. run function sacks:ui/row {i:1063}
execute if score @s sack.poplar_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_glazed_terracotta matches 1.. run function sacks:ui/row {i:685}
execute if score @s sack.purple_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_terracotta matches 1.. run function sacks:ui/row {i:1341}
execute if score @s sack.purple_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_glazed_terracotta matches 1.. run function sacks:ui/row {i:686}
execute if score @s sack.red_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_terracotta matches 1.. run function sacks:ui/row {i:1342}
execute if score @s sack.red_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_tulip matches 1.. run function sacks:ui/row {i:1384}
execute if score @s sack.red_tulip matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.redstone_torch matches 1.. run function sacks:ui/row {i:1122}
execute if score @s sack.redstone_torch matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smithing_table matches 1.. run function sacks:ui/row {i:1213}
execute if score @s sack.smithing_table matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bolt_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:185}
execute if score @s sack.bolt_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.coast_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:339}
execute if score @s sack.coast_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dune_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:566}
execute if score @s sack.dune_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.eye_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:617}
execute if score @s sack.eye_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flow_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:656}
execute if score @s sack.flow_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.host_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:765}
execute if score @s sack.host_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_upgrade_smithing_template matches 1.. run function sacks:ui/row {i:937}
execute if score @s sack.netherite_upgrade_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raiser_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1114}
execute if score @s sack.raiser_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.rib_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1133}
execute if score @s sack.rib_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sentry_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1158}
execute if score @s sack.sentry_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.shaper_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1159}
execute if score @s sack.shaper_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.silence_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1194}
execute if score @s sack.silence_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.snout_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1228}
execute if score @s sack.snout_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spire_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1240}
execute if score @s sack.spire_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tide_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1345}
execute if score @s sack.tide_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.vex_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1391}
execute if score @s sack.vex_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ward_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1393}
execute if score @s sack.ward_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wayfinder_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1457}
execute if score @s sack.wayfinder_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wild_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1475}
execute if score @s sack.wild_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.soul_torch matches 1.. run function sacks:ui/row {i:1238}
execute if score @s sack.soul_torch matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_trapdoor matches 1.. run function sacks:ui/row {i:1364}
execute if score @s sack.spruce_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.taiga_village_map matches 1.. run function sacks:ui/row {i:1325}
execute if score @s sack.taiga_village_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tall_dry_grass matches 1.. run function sacks:ui/row {i:1326}
execute if score @s sack.tall_dry_grass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tall_grass matches 1.. run function sacks:ui/row {i:1327}
execute if score @s sack.tall_grass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.target matches 1.. run function sacks:ui/row {i:1328}
execute if score @s sack.target matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.terracotta matches 1.. run function sacks:ui/row {i:12}
execute if score @s sack.terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tinted_glass matches 1.. run function sacks:ui/row {i:1346}
execute if score @s sack.tinted_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tipped_arrow matches 1.. run function sacks:ui/row {i:1347}
execute if score @s sack.tipped_arrow matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tnt matches 1.. run function sacks:ui/row {i:1348}
execute if score @s sack.tnt matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.torch matches 1.. run function sacks:ui/row {i:1350}
execute if score @s sack.torch matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.torchflower matches 1.. run function sacks:ui/row {i:1351}
execute if score @s sack.torchflower matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.torchflower_seeds matches 1.. run function sacks:ui/row {i:1352}
execute if score @s sack.torchflower_seeds matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.totem_of_undying matches 1.. run function sacks:ui/row {i:1353}
execute if score @s sack.totem_of_undying matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.trapped_chest matches 1.. run function sacks:ui/row {i:1366}
execute if score @s sack.trapped_chest matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.trial_key matches 1.. run function sacks:ui/row {i:1367}
execute if score @s sack.trial_key matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.trident matches 1.. run function sacks:ui/row {i:1368}
execute if score @s sack.trident matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tripwire_hook matches 1.. run function sacks:ui/row {i:1369}
execute if score @s sack.tripwire_hook matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tropical_fish matches 1.. run function sacks:ui/row {i:1370}
execute if score @s sack.tropical_fish matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tube_coral matches 1.. run function sacks:ui/row {i:1372}
execute if score @s sack.tube_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tube_coral_block matches 1.. run function sacks:ui/row {i:1373}
execute if score @s sack.tube_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tube_coral_fan matches 1.. run function sacks:ui/row {i:1374}
execute if score @s sack.tube_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff matches 1.. run function sacks:ui/row {i:7}
execute if score @s sack.tuff matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_brick_slab matches 1.. run function sacks:ui/row {i:1375}
execute if score @s sack.tuff_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_brick_stairs matches 1.. run function sacks:ui/row {i:1376}
execute if score @s sack.tuff_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_brick_wall matches 1.. run function sacks:ui/row {i:1377}
execute if score @s sack.tuff_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_bricks matches 1.. run function sacks:ui/row {i:1378}
execute if score @s sack.tuff_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_slab matches 1.. run function sacks:ui/row {i:1379}
execute if score @s sack.tuff_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_stairs matches 1.. run function sacks:ui/row {i:1380}
execute if score @s sack.tuff_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_wall matches 1.. run function sacks:ui/row {i:1381}
execute if score @s sack.tuff_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.turtle_egg matches 1.. run function sacks:ui/row {i:1386}
execute if score @s sack.turtle_egg matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.turtle_scute matches 1.. run function sacks:ui/row {i:1388}
execute if score @s sack.turtle_scute matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.turtle_helmet matches 1.. run function sacks:ui/row {i:1387}
execute if score @s sack.turtle_helmet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.twisting_vines matches 1.. run function sacks:ui/row {i:1389}
execute if score @s sack.twisting_vines matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_trapdoor matches 1.. run function sacks:ui/row {i:1365}
execute if score @s sack.warped_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_trapdoor matches 1.. run function sacks:ui/row {i:1407}
execute if score @s sack.waxed_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_trapdoor matches 1.. run function sacks:ui/row {i:1421}
execute if score @s sack.waxed_exposed_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_trapdoor matches 1.. run function sacks:ui/row {i:1437}
execute if score @s sack.waxed_oxidized_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_trapdoor matches 1.. run function sacks:ui/row {i:1452}
execute if score @s sack.waxed_weathered_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_trapdoor matches 1.. run function sacks:ui/row {i:1468}
execute if score @s sack.weathered_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_glazed_terracotta matches 1.. run function sacks:ui/row {i:687}
execute if score @s sack.white_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_terracotta matches 1.. run function sacks:ui/row {i:1343}
execute if score @s sack.white_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_tulip matches 1.. run function sacks:ui/row {i:1385}
execute if score @s sack.white_tulip matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_glazed_terracotta matches 1.. run function sacks:ui/row {i:688}
execute if score @s sack.yellow_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_terracotta matches 1.. run function sacks:ui/row {i:1344}
execute if score @s sack.yellow_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with T.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
