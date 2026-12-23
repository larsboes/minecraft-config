# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: T","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.acacia_trapdoor matches 1.. run function sacks:ui/row {i:1327}
execute if score @s sack.acacia_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_trapdoor matches 1.. run function sacks:ui/row {i:1328}
execute if score @s sack.bamboo_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_trapdoor matches 1.. run function sacks:ui/row {i:1329}
execute if score @s sack.birch_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_glazed_terracotta matches 1.. run function sacks:ui/row {i:666}
execute if score @s sack.black_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_terracotta matches 1.. run function sacks:ui/row {i:1302}
execute if score @s sack.black_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_glazed_terracotta matches 1.. run function sacks:ui/row {i:667}
execute if score @s sack.blue_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_terracotta matches 1.. run function sacks:ui/row {i:1303}
execute if score @s sack.blue_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_glazed_terracotta matches 1.. run function sacks:ui/row {i:668}
execute if score @s sack.brown_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_terracotta matches 1.. run function sacks:ui/row {i:1304}
execute if score @s sack.brown_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tadpole_bucket matches 1.. run function sacks:ui/row {i:1297}
execute if score @s sack.tadpole_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tropical_fish_bucket matches 1.. run function sacks:ui/row {i:1344}
execute if score @s sack.tropical_fish_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_treasure_map matches 1.. run function sacks:ui/row {i:227}
execute if score @s sack.buried_treasure_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_trial_chambers_map matches 1.. run function sacks:ui/row {i:228}
execute if score @s sack.buried_trial_chambers_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cartography_table matches 1.. run function sacks:ui/row {i:281}
execute if score @s sack.cartography_table matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_trapdoor matches 1.. run function sacks:ui/row {i:1330}
execute if score @s sack.cherry_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_tuff matches 1.. run function sacks:ui/row {i:315}
execute if score @s sack.chiseled_tuff matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_tuff_bricks matches 1.. run function sacks:ui/row {i:316}
execute if score @s sack.chiseled_tuff_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_torch matches 1.. run function sacks:ui/row {i:441}
execute if score @s sack.copper_torch matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_trapdoor matches 1.. run function sacks:ui/row {i:442}
execute if score @s sack.copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_deepslate_tiles matches 1.. run function sacks:ui/row {i:445}
execute if score @s sack.cracked_deepslate_tiles matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crafting_table matches 1.. run function sacks:ui/row {i:450}
execute if score @s sack.crafting_table matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_trapdoor matches 1.. run function sacks:ui/row {i:1331}
execute if score @s sack.crimson_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_glazed_terracotta matches 1.. run function sacks:ui/row {i:669}
execute if score @s sack.cyan_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_terracotta matches 1.. run function sacks:ui/row {i:1305}
execute if score @s sack.cyan_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_trapdoor matches 1.. run function sacks:ui/row {i:1332}
execute if score @s sack.dark_oak_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_tube_coral matches 1.. run function sacks:ui/row {i:498}
execute if score @s sack.dead_tube_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_tube_coral_block matches 1.. run function sacks:ui/row {i:499}
execute if score @s sack.dead_tube_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_tube_coral_fan matches 1.. run function sacks:ui/row {i:500}
execute if score @s sack.dead_tube_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_tile_slab matches 1.. run function sacks:ui/row {i:514}
execute if score @s sack.deepslate_tile_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_tile_stairs matches 1.. run function sacks:ui/row {i:515}
execute if score @s sack.deepslate_tile_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_tile_wall matches 1.. run function sacks:ui/row {i:516}
execute if score @s sack.deepslate_tile_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_tiles matches 1.. run function sacks:ui/row {i:517}
execute if score @s sack.deepslate_tiles matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.enchanting_table matches 1.. run function sacks:ui/row {i:584}
execute if score @s sack.enchanting_table matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_trapdoor matches 1.. run function sacks:ui/row {i:605}
execute if score @s sack.exposed_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.fletching_table matches 1.. run function sacks:ui/row {i:647}
execute if score @s sack.fletching_table matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ghast_tear matches 1.. run function sacks:ui/row {i:662}
execute if score @s sack.ghast_tear matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_glazed_terracotta matches 1.. run function sacks:ui/row {i:670}
execute if score @s sack.gray_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_terracotta matches 1.. run function sacks:ui/row {i:1306}
execute if score @s sack.gray_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_glazed_terracotta matches 1.. run function sacks:ui/row {i:671}
execute if score @s sack.green_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_terracotta matches 1.. run function sacks:ui/row {i:1307}
execute if score @s sack.green_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.heart_of_the_sea matches 1.. run function sacks:ui/row {i:744}
execute if score @s sack.heart_of_the_sea matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_trapdoor matches 1.. run function sacks:ui/row {i:790}
execute if score @s sack.iron_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_trapdoor matches 1.. run function sacks:ui/row {i:1333}
execute if score @s sack.jungle_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.leather_chestplate matches 1.. run function sacks:ui/row {i:804}
execute if score @s sack.leather_chestplate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_glazed_terracotta matches 1.. run function sacks:ui/row {i:672}
execute if score @s sack.light_blue_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_terracotta matches 1.. run function sacks:ui/row {i:1308}
execute if score @s sack.light_blue_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_glazed_terracotta matches 1.. run function sacks:ui/row {i:673}
execute if score @s sack.light_gray_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_terracotta matches 1.. run function sacks:ui/row {i:1309}
execute if score @s sack.light_gray_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lily_of_the_valley matches 1.. run function sacks:ui/row {i:822}
execute if score @s sack.lily_of_the_valley matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_glazed_terracotta matches 1.. run function sacks:ui/row {i:674}
execute if score @s sack.lime_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_terracotta matches 1.. run function sacks:ui/row {i:1310}
execute if score @s sack.lime_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_glazed_terracotta matches 1.. run function sacks:ui/row {i:675}
execute if score @s sack.magenta_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_terracotta matches 1.. run function sacks:ui/row {i:1311}
execute if score @s sack.magenta_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_trapdoor matches 1.. run function sacks:ui/row {i:1334}
execute if score @s sack.mangrove_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tnt_minecart matches 1.. run function sacks:ui/row {i:1322}
execute if score @s sack.tnt_minecart matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.name_tag matches 1.. run function sacks:ui/row {i:894}
execute if score @s sack.name_tag matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_trapdoor matches 1.. run function sacks:ui/row {i:1335}
execute if score @s sack.oak_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ominous_trial_key matches 1.. run function sacks:ui/row {i:934}
execute if score @s sack.ominous_trial_key matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_glazed_terracotta matches 1.. run function sacks:ui/row {i:676}
execute if score @s sack.orange_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_terracotta matches 1.. run function sacks:ui/row {i:1312}
execute if score @s sack.orange_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_tulip matches 1.. run function sacks:ui/row {i:1355}
execute if score @s sack.orange_tulip matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_trapdoor matches 1.. run function sacks:ui/row {i:948}
execute if score @s sack.oxidized_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_trapdoor matches 1.. run function sacks:ui/row {i:1336}
execute if score @s sack.pale_oak_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_glazed_terracotta matches 1.. run function sacks:ui/row {i:677}
execute if score @s sack.pink_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_terracotta matches 1.. run function sacks:ui/row {i:1313}
execute if score @s sack.pink_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_tulip matches 1.. run function sacks:ui/row {i:1356}
execute if score @s sack.pink_tulip matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_tuff matches 1.. run function sacks:ui/row {i:1017}
execute if score @s sack.polished_tuff matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_tuff_slab matches 1.. run function sacks:ui/row {i:1018}
execute if score @s sack.polished_tuff_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_tuff_stairs matches 1.. run function sacks:ui/row {i:1019}
execute if score @s sack.polished_tuff_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_tuff_wall matches 1.. run function sacks:ui/row {i:1020}
execute if score @s sack.polished_tuff_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_trapdoor matches 1.. run function sacks:ui/row {i:1040}
execute if score @s sack.poplar_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_glazed_terracotta matches 1.. run function sacks:ui/row {i:678}
execute if score @s sack.purple_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_terracotta matches 1.. run function sacks:ui/row {i:1314}
execute if score @s sack.purple_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_glazed_terracotta matches 1.. run function sacks:ui/row {i:679}
execute if score @s sack.red_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_terracotta matches 1.. run function sacks:ui/row {i:1315}
execute if score @s sack.red_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_tulip matches 1.. run function sacks:ui/row {i:1357}
execute if score @s sack.red_tulip matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.redstone_torch matches 1.. run function sacks:ui/row {i:1099}
execute if score @s sack.redstone_torch matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smithing_table matches 1.. run function sacks:ui/row {i:1190}
execute if score @s sack.smithing_table matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bolt_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:185}
execute if score @s sack.bolt_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.coast_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:332}
execute if score @s sack.coast_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dune_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:559}
execute if score @s sack.dune_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.eye_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:610}
execute if score @s sack.eye_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flow_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:649}
execute if score @s sack.flow_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.host_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:758}
execute if score @s sack.host_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_upgrade_smithing_template matches 1.. run function sacks:ui/row {i:926}
execute if score @s sack.netherite_upgrade_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raiser_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1091}
execute if score @s sack.raiser_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.rib_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1110}
execute if score @s sack.rib_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sentry_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1135}
execute if score @s sack.sentry_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.shaper_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1136}
execute if score @s sack.shaper_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.silence_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1171}
execute if score @s sack.silence_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.snout_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1205}
execute if score @s sack.snout_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spire_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1213}
execute if score @s sack.spire_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tide_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1318}
execute if score @s sack.tide_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.vex_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1364}
execute if score @s sack.vex_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ward_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1366}
execute if score @s sack.ward_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wayfinder_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1430}
execute if score @s sack.wayfinder_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wild_armor_trim_smithing_template matches 1.. run function sacks:ui/row {i:1448}
execute if score @s sack.wild_armor_trim_smithing_template matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.soul_torch matches 1.. run function sacks:ui/row {i:1211}
execute if score @s sack.soul_torch matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_trapdoor matches 1.. run function sacks:ui/row {i:1337}
execute if score @s sack.spruce_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.taiga_village_map matches 1.. run function sacks:ui/row {i:1298}
execute if score @s sack.taiga_village_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tall_dry_grass matches 1.. run function sacks:ui/row {i:1299}
execute if score @s sack.tall_dry_grass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tall_grass matches 1.. run function sacks:ui/row {i:1300}
execute if score @s sack.tall_grass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.target matches 1.. run function sacks:ui/row {i:1301}
execute if score @s sack.target matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.terracotta matches 1.. run function sacks:ui/row {i:12}
execute if score @s sack.terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tinted_glass matches 1.. run function sacks:ui/row {i:1319}
execute if score @s sack.tinted_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tipped_arrow matches 1.. run function sacks:ui/row {i:1320}
execute if score @s sack.tipped_arrow matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tnt matches 1.. run function sacks:ui/row {i:1321}
execute if score @s sack.tnt matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.torch matches 1.. run function sacks:ui/row {i:1323}
execute if score @s sack.torch matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.torchflower matches 1.. run function sacks:ui/row {i:1324}
execute if score @s sack.torchflower matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.torchflower_seeds matches 1.. run function sacks:ui/row {i:1325}
execute if score @s sack.torchflower_seeds matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.totem_of_undying matches 1.. run function sacks:ui/row {i:1326}
execute if score @s sack.totem_of_undying matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.trapped_chest matches 1.. run function sacks:ui/row {i:1339}
execute if score @s sack.trapped_chest matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.trial_key matches 1.. run function sacks:ui/row {i:1340}
execute if score @s sack.trial_key matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.trident matches 1.. run function sacks:ui/row {i:1341}
execute if score @s sack.trident matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tripwire_hook matches 1.. run function sacks:ui/row {i:1342}
execute if score @s sack.tripwire_hook matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tropical_fish matches 1.. run function sacks:ui/row {i:1343}
execute if score @s sack.tropical_fish matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tube_coral matches 1.. run function sacks:ui/row {i:1345}
execute if score @s sack.tube_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tube_coral_block matches 1.. run function sacks:ui/row {i:1346}
execute if score @s sack.tube_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tube_coral_fan matches 1.. run function sacks:ui/row {i:1347}
execute if score @s sack.tube_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff matches 1.. run function sacks:ui/row {i:7}
execute if score @s sack.tuff matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_brick_slab matches 1.. run function sacks:ui/row {i:1348}
execute if score @s sack.tuff_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_brick_stairs matches 1.. run function sacks:ui/row {i:1349}
execute if score @s sack.tuff_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_brick_wall matches 1.. run function sacks:ui/row {i:1350}
execute if score @s sack.tuff_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_bricks matches 1.. run function sacks:ui/row {i:1351}
execute if score @s sack.tuff_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_slab matches 1.. run function sacks:ui/row {i:1352}
execute if score @s sack.tuff_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_stairs matches 1.. run function sacks:ui/row {i:1353}
execute if score @s sack.tuff_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_wall matches 1.. run function sacks:ui/row {i:1354}
execute if score @s sack.tuff_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.turtle_egg matches 1.. run function sacks:ui/row {i:1359}
execute if score @s sack.turtle_egg matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.turtle_scute matches 1.. run function sacks:ui/row {i:1361}
execute if score @s sack.turtle_scute matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.turtle_helmet matches 1.. run function sacks:ui/row {i:1360}
execute if score @s sack.turtle_helmet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.twisting_vines matches 1.. run function sacks:ui/row {i:1362}
execute if score @s sack.twisting_vines matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_trapdoor matches 1.. run function sacks:ui/row {i:1338}
execute if score @s sack.warped_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_trapdoor matches 1.. run function sacks:ui/row {i:1380}
execute if score @s sack.waxed_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_trapdoor matches 1.. run function sacks:ui/row {i:1394}
execute if score @s sack.waxed_exposed_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_trapdoor matches 1.. run function sacks:ui/row {i:1410}
execute if score @s sack.waxed_oxidized_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_trapdoor matches 1.. run function sacks:ui/row {i:1425}
execute if score @s sack.waxed_weathered_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_trapdoor matches 1.. run function sacks:ui/row {i:1441}
execute if score @s sack.weathered_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_glazed_terracotta matches 1.. run function sacks:ui/row {i:680}
execute if score @s sack.white_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_terracotta matches 1.. run function sacks:ui/row {i:1316}
execute if score @s sack.white_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_tulip matches 1.. run function sacks:ui/row {i:1358}
execute if score @s sack.white_tulip matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_glazed_terracotta matches 1.. run function sacks:ui/row {i:681}
execute if score @s sack.yellow_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_terracotta matches 1.. run function sacks:ui/row {i:1317}
execute if score @s sack.yellow_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with T.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
