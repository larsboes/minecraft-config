# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: S","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.acacia_hanging_sign matches 1.. run function sacks:ui/row {i:722}
execute if score @s sack.acacia_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_sapling matches 1.. run function sacks:ui/row {i:60}
execute if score @s sack.acacia_sapling matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_shelf matches 1.. run function sacks:ui/row {i:1162}
execute if score @s sack.acacia_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_sign matches 1.. run function sacks:ui/row {i:1182}
execute if score @s sack.acacia_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_slab matches 1.. run function sacks:ui/row {i:1198}
execute if score @s sack.acacia_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_stairs matches 1.. run function sacks:ui/row {i:1277}
execute if score @s sack.acacia_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.amethyst_shard matches 1.. run function sacks:ui/row {i:23}
execute if score @s sack.amethyst_shard matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.andesite_slab matches 1.. run function sacks:ui/row {i:115}
execute if score @s sack.andesite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.andesite_stairs matches 1.. run function sacks:ui/row {i:116}
execute if score @s sack.andesite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.angler_pottery_sherd matches 1.. run function sacks:ui/row {i:118}
execute if score @s sack.angler_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.archer_pottery_sherd matches 1.. run function sacks:ui/row {i:120}
execute if score @s sack.archer_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.armadillo_scute matches 1.. run function sacks:ui/row {i:121}
execute if score @s sack.armadillo_scute matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.armor_stand matches 1.. run function sacks:ui/row {i:122}
execute if score @s sack.armor_stand matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.arms_up_pottery_sherd matches 1.. run function sacks:ui/row {i:123}
execute if score @s sack.arms_up_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_hanging_sign matches 1.. run function sacks:ui/row {i:723}
execute if score @s sack.bamboo_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_mosaic_slab matches 1.. run function sacks:ui/row {i:857}
execute if score @s sack.bamboo_mosaic_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_mosaic_stairs matches 1.. run function sacks:ui/row {i:858}
execute if score @s sack.bamboo_mosaic_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_shelf matches 1.. run function sacks:ui/row {i:1163}
execute if score @s sack.bamboo_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_sign matches 1.. run function sacks:ui/row {i:1183}
execute if score @s sack.bamboo_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_slab matches 1.. run function sacks:ui/row {i:1199}
execute if score @s sack.bamboo_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_stairs matches 1.. run function sacks:ui/row {i:1278}
execute if score @s sack.bamboo_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.beetroot_seeds matches 1.. run function sacks:ui/row {i:71}
execute if score @s sack.beetroot_seeds matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.beetroot_soup matches 1.. run function sacks:ui/row {i:166}
execute if score @s sack.beetroot_soup matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_hanging_sign matches 1.. run function sacks:ui/row {i:724}
execute if score @s sack.birch_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.black_concrete_slab matches 1.. run function sacks:ui/row {i:384}
execute if score @s sack.black_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_concrete_stairs matches 1.. run function sacks:ui/row {i:400}
execute if score @s sack.black_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_stained_glass matches 1.. run function sacks:ui/row {i:1245}
execute if score @s sack.black_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_stained_glass_pane matches 1.. run function sacks:ui/row {i:1261}
execute if score @s sack.black_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_wool_slab matches 1.. run function sacks:ui/row {i:1522}
execute if score @s sack.black_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_wool_stairs matches 1.. run function sacks:ui/row {i:1538}
execute if score @s sack.black_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blackstone_slab matches 1.. run function sacks:ui/row {i:169}
execute if score @s sack.blackstone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blackstone_stairs matches 1.. run function sacks:ui/row {i:170}
execute if score @s sack.blackstone_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blade_pottery_sherd matches 1.. run function sacks:ui/row {i:172}
execute if score @s sack.blade_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_bamboo_block matches 1.. run function sacks:ui/row {i:175}
execute if score @s sack.stripped_bamboo_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_concrete_slab matches 1.. run function sacks:ui/row {i:385}
execute if score @s sack.blue_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_concrete_stairs matches 1.. run function sacks:ui/row {i:401}
execute if score @s sack.blue_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_stained_glass matches 1.. run function sacks:ui/row {i:1246}
execute if score @s sack.blue_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_stained_glass_pane matches 1.. run function sacks:ui/row {i:1262}
execute if score @s sack.blue_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_wool_slab matches 1.. run function sacks:ui/row {i:1523}
execute if score @s sack.blue_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_wool_stairs matches 1.. run function sacks:ui/row {i:1539}
execute if score @s sack.blue_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brewer_pottery_sherd matches 1.. run function sacks:ui/row {i:197}
execute if score @s sack.brewer_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brewing_stand matches 1.. run function sacks:ui/row {i:198}
execute if score @s sack.brewing_stand matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brick_slab matches 1.. run function sacks:ui/row {i:199}
execute if score @s sack.brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brick_stairs matches 1.. run function sacks:ui/row {i:200}
execute if score @s sack.brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_concrete_slab matches 1.. run function sacks:ui/row {i:386}
execute if score @s sack.brown_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_concrete_stairs matches 1.. run function sacks:ui/row {i:402}
execute if score @s sack.brown_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_stained_glass matches 1.. run function sacks:ui/row {i:1247}
execute if score @s sack.brown_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_stained_glass_pane matches 1.. run function sacks:ui/row {i:1263}
execute if score @s sack.brown_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_wool_slab matches 1.. run function sacks:ui/row {i:1524}
execute if score @s sack.brown_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_wool_stairs matches 1.. run function sacks:ui/row {i:1540}
execute if score @s sack.brown_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.salmon_bucket matches 1.. run function sacks:ui/row {i:1140}
execute if score @s sack.salmon_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_cube_bucket matches 1.. run function sacks:ui/row {i:1314}
execute if score @s sack.sulfur_cube_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.burn_pottery_sherd matches 1.. run function sacks:ui/row {i:230}
execute if score @s sack.burn_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.calcite_slab matches 1.. run function sacks:ui/row {i:247}
execute if score @s sack.calcite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.calcite_stairs matches 1.. run function sacks:ui/row {i:248}
execute if score @s sack.calcite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.calibrated_sculk_sensor matches 1.. run function sacks:ui/row {i:250}
execute if score @s sack.calibrated_sculk_sensor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.carrot_on_a_stick matches 1.. run function sacks:ui/row {i:285}
execute if score @s sack.carrot_on_a_stick matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_hanging_sign matches 1.. run function sacks:ui/row {i:725}
execute if score @s sack.cherry_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_sapling matches 1.. run function sacks:ui/row {i:62}
execute if score @s sack.cherry_sapling matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_shelf matches 1.. run function sacks:ui/row {i:1165}
execute if score @s sack.cherry_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_sign matches 1.. run function sacks:ui/row {i:1185}
execute if score @s sack.cherry_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_slab matches 1.. run function sacks:ui/row {i:1201}
execute if score @s sack.cherry_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_stairs matches 1.. run function sacks:ui/row {i:1280}
execute if score @s sack.cherry_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_red_sandstone matches 1.. run function sacks:ui/row {i:316}
execute if score @s sack.chiseled_red_sandstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_sandstone matches 1.. run function sacks:ui/row {i:318}
execute if score @s sack.chiseled_sandstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_soulshale matches 1.. run function sacks:ui/row {i:319}
execute if score @s sack.chiseled_soulshale matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_stone_bricks matches 1.. run function sacks:ui/row {i:320}
execute if score @s sack.chiseled_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_sulfur matches 1.. run function sacks:ui/row {i:321}
execute if score @s sack.chiseled_sulfur matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_brick_slab matches 1.. run function sacks:ui/row {i:327}
execute if score @s sack.cinnabar_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_brick_stairs matches 1.. run function sacks:ui/row {i:328}
execute if score @s sack.cinnabar_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_slab matches 1.. run function sacks:ui/row {i:331}
execute if score @s sack.cinnabar_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_stairs matches 1.. run function sacks:ui/row {i:332}
execute if score @s sack.cinnabar_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cobbled_deepslate_slab matches 1.. run function sacks:ui/row {i:340}
execute if score @s sack.cobbled_deepslate_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cobbled_deepslate_stairs matches 1.. run function sacks:ui/row {i:341}
execute if score @s sack.cobbled_deepslate_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cobblestone_slab matches 1.. run function sacks:ui/row {i:343}
execute if score @s sack.cobblestone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cobblestone_stairs matches 1.. run function sacks:ui/row {i:344}
execute if score @s sack.cobblestone_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cooked_salmon matches 1.. run function sacks:ui/row {i:423}
execute if score @s sack.cooked_salmon matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_golem_statue matches 1.. run function sacks:ui/row {i:434}
execute if score @s sack.copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_shovel matches 1.. run function sacks:ui/row {i:445}
execute if score @s sack.copper_shovel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_spear matches 1.. run function sacks:ui/row {i:446}
execute if score @s sack.copper_spear matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_sword matches 1.. run function sacks:ui/row {i:447}
execute if score @s sack.copper_sword matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_stone_bricks matches 1.. run function sacks:ui/row {i:455}
execute if score @s sack.cracked_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_hanging_sign matches 1.. run function sacks:ui/row {i:726}
execute if score @s sack.crimson_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_shelf matches 1.. run function sacks:ui/row {i:1166}
execute if score @s sack.crimson_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_sign matches 1.. run function sacks:ui/row {i:1186}
execute if score @s sack.crimson_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_slab matches 1.. run function sacks:ui/row {i:1202}
execute if score @s sack.crimson_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_stairs matches 1.. run function sacks:ui/row {i:1281}
execute if score @s sack.crimson_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_stem matches 1.. run function sacks:ui/row {i:104}
execute if score @s sack.crimson_stem matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cut_copper_slab matches 1.. run function sacks:ui/row {i:479}
execute if score @s sack.cut_copper_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cut_copper_stairs matches 1.. run function sacks:ui/row {i:480}
execute if score @s sack.cut_copper_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cut_red_sandstone matches 1.. run function sacks:ui/row {i:481}
execute if score @s sack.cut_red_sandstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cut_red_sandstone_slab matches 1.. run function sacks:ui/row {i:482}
execute if score @s sack.cut_red_sandstone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cut_sandstone matches 1.. run function sacks:ui/row {i:483}
execute if score @s sack.cut_sandstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cut_sandstone_slab matches 1.. run function sacks:ui/row {i:484}
execute if score @s sack.cut_sandstone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_concrete_slab matches 1.. run function sacks:ui/row {i:387}
execute if score @s sack.cyan_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_concrete_stairs matches 1.. run function sacks:ui/row {i:403}
execute if score @s sack.cyan_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_stained_glass matches 1.. run function sacks:ui/row {i:1248}
execute if score @s sack.cyan_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_stained_glass_pane matches 1.. run function sacks:ui/row {i:1264}
execute if score @s sack.cyan_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_wool_slab matches 1.. run function sacks:ui/row {i:1525}
execute if score @s sack.cyan_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_wool_stairs matches 1.. run function sacks:ui/row {i:1541}
execute if score @s sack.cyan_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.danger_pottery_sherd matches 1.. run function sacks:ui/row {i:487}
execute if score @s sack.danger_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_hanging_sign matches 1.. run function sacks:ui/row {i:727}
execute if score @s sack.dark_oak_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_sapling matches 1.. run function sacks:ui/row {i:61}
execute if score @s sack.dark_oak_sapling matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_shelf matches 1.. run function sacks:ui/row {i:1167}
execute if score @s sack.dark_oak_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_sign matches 1.. run function sacks:ui/row {i:1187}
execute if score @s sack.dark_oak_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_slab matches 1.. run function sacks:ui/row {i:1203}
execute if score @s sack.dark_oak_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_stairs matches 1.. run function sacks:ui/row {i:1282}
execute if score @s sack.dark_oak_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_prismarine_slab matches 1.. run function sacks:ui/row {i:489}
execute if score @s sack.dark_prismarine_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_prismarine_stairs matches 1.. run function sacks:ui/row {i:490}
execute if score @s sack.dark_prismarine_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_brick_slab matches 1.. run function sacks:ui/row {i:509}
execute if score @s sack.deepslate_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_brick_stairs matches 1.. run function sacks:ui/row {i:510}
execute if score @s sack.deepslate_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_tile_slab matches 1.. run function sacks:ui/row {i:521}
execute if score @s sack.deepslate_tile_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_tile_stairs matches 1.. run function sacks:ui/row {i:522}
execute if score @s sack.deepslate_tile_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_shovel matches 1.. run function sacks:ui/row {i:539}
execute if score @s sack.diamond_shovel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_spear matches 1.. run function sacks:ui/row {i:540}
execute if score @s sack.diamond_spear matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_sword matches 1.. run function sacks:ui/row {i:541}
execute if score @s sack.diamond_sword matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diorite_slab matches 1.. run function sacks:ui/row {i:542}
execute if score @s sack.diorite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diorite_stairs matches 1.. run function sacks:ui/row {i:543}
execute if score @s sack.diorite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dragon_breath matches 1.. run function sacks:ui/row {i:559}
execute if score @s sack.dragon_breath matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.echo_shard matches 1.. run function sacks:ui/row {i:583}
execute if score @s sack.echo_shard matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.explorer_pottery_sherd matches 1.. run function sacks:ui/row {i:601}
execute if score @s sack.explorer_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_golem_statue matches 1.. run function sacks:ui/row {i:609}
execute if score @s sack.exposed_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_cut_copper_slab matches 1.. run function sacks:ui/row {i:614}
execute if score @s sack.exposed_cut_copper_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_cut_copper_stairs matches 1.. run function sacks:ui/row {i:615}
execute if score @s sack.exposed_cut_copper_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.fermented_spider_eye matches 1.. run function sacks:ui/row {i:642}
execute if score @s sack.fermented_spider_eye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.firework_star matches 1.. run function sacks:ui/row {i:652}
execute if score @s sack.firework_star matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flint_and_steel matches 1.. run function sacks:ui/row {i:655}
execute if score @s sack.flint_and_steel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flow_pottery_sherd matches 1.. run function sacks:ui/row {i:658}
execute if score @s sack.flow_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.friend_pottery_sherd matches 1.. run function sacks:ui/row {i:663}
execute if score @s sack.friend_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glistering_melon_slice matches 1.. run function sacks:ui/row {i:689}
execute if score @s sack.glistering_melon_slice matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glow_ink_sac matches 1.. run function sacks:ui/row {i:692}
execute if score @s sack.glow_ink_sac matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_shovel matches 1.. run function sacks:ui/row {i:711}
execute if score @s sack.golden_shovel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_spear matches 1.. run function sacks:ui/row {i:712}
execute if score @s sack.golden_spear matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_sword matches 1.. run function sacks:ui/row {i:713}
execute if score @s sack.golden_sword matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.granite_slab matches 1.. run function sacks:ui/row {i:714}
execute if score @s sack.granite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.granite_stairs matches 1.. run function sacks:ui/row {i:715}
execute if score @s sack.granite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_concrete_slab matches 1.. run function sacks:ui/row {i:388}
execute if score @s sack.gray_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_concrete_stairs matches 1.. run function sacks:ui/row {i:404}
execute if score @s sack.gray_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_stained_glass matches 1.. run function sacks:ui/row {i:1249}
execute if score @s sack.gray_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_stained_glass_pane matches 1.. run function sacks:ui/row {i:1265}
execute if score @s sack.gray_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_wool_slab matches 1.. run function sacks:ui/row {i:1526}
execute if score @s sack.gray_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_wool_stairs matches 1.. run function sacks:ui/row {i:1542}
execute if score @s sack.gray_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_concrete_slab matches 1.. run function sacks:ui/row {i:389}
execute if score @s sack.green_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_concrete_stairs matches 1.. run function sacks:ui/row {i:405}
execute if score @s sack.green_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_stained_glass matches 1.. run function sacks:ui/row {i:1250}
execute if score @s sack.green_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_stained_glass_pane matches 1.. run function sacks:ui/row {i:1266}
execute if score @s sack.green_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_wool_slab matches 1.. run function sacks:ui/row {i:1527}
execute if score @s sack.green_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_wool_stairs matches 1.. run function sacks:ui/row {i:1543}
execute if score @s sack.green_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.guster_pottery_sherd matches 1.. run function sacks:ui/row {i:720}
execute if score @s sack.guster_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.heart_of_the_sea matches 1.. run function sacks:ui/row {i:751}
execute if score @s sack.heart_of_the_sea matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.heart_pottery_sherd matches 1.. run function sacks:ui/row {i:752}
execute if score @s sack.heart_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.heartbreak_pottery_sherd matches 1.. run function sacks:ui/row {i:753}
execute if score @s sack.heartbreak_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.howl_pottery_sherd matches 1.. run function sacks:ui/row {i:766}
execute if score @s sack.howl_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_chiseled_stone_bricks matches 1.. run function sacks:ui/row {i:776}
execute if score @s sack.infested_chiseled_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_cracked_stone_bricks matches 1.. run function sacks:ui/row {i:778}
execute if score @s sack.infested_cracked_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_mossy_stone_bricks matches 1.. run function sacks:ui/row {i:780}
execute if score @s sack.infested_mossy_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_stone matches 1.. run function sacks:ui/row {i:781}
execute if score @s sack.infested_stone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_stone_bricks matches 1.. run function sacks:ui/row {i:782}
execute if score @s sack.infested_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ink_sac matches 1.. run function sacks:ui/row {i:92}
execute if score @s sack.ink_sac matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_shovel matches 1.. run function sacks:ui/row {i:797}
execute if score @s sack.iron_shovel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_spear matches 1.. run function sacks:ui/row {i:798}
execute if score @s sack.iron_spear matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_sword matches 1.. run function sacks:ui/row {i:799}
execute if score @s sack.iron_sword matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_hanging_sign matches 1.. run function sacks:ui/row {i:728}
execute if score @s sack.jungle_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_sapling matches 1.. run function sacks:ui/row {i:59}
execute if score @s sack.jungle_sapling matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_shelf matches 1.. run function sacks:ui/row {i:1168}
execute if score @s sack.jungle_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_sign matches 1.. run function sacks:ui/row {i:1188}
execute if score @s sack.jungle_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_slab matches 1.. run function sacks:ui/row {i:1204}
execute if score @s sack.jungle_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_stairs matches 1.. run function sacks:ui/row {i:1283}
execute if score @s sack.jungle_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_concrete_slab matches 1.. run function sacks:ui/row {i:390}
execute if score @s sack.light_blue_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_concrete_stairs matches 1.. run function sacks:ui/row {i:406}
execute if score @s sack.light_blue_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_stained_glass matches 1.. run function sacks:ui/row {i:1251}
execute if score @s sack.light_blue_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_stained_glass_pane matches 1.. run function sacks:ui/row {i:1267}
execute if score @s sack.light_blue_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_wool_slab matches 1.. run function sacks:ui/row {i:1528}
execute if score @s sack.light_blue_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_wool_stairs matches 1.. run function sacks:ui/row {i:1544}
execute if score @s sack.light_blue_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_concrete_slab matches 1.. run function sacks:ui/row {i:391}
execute if score @s sack.light_gray_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_concrete_stairs matches 1.. run function sacks:ui/row {i:407}
execute if score @s sack.light_gray_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_stained_glass matches 1.. run function sacks:ui/row {i:1252}
execute if score @s sack.light_gray_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_stained_glass_pane matches 1.. run function sacks:ui/row {i:1268}
execute if score @s sack.light_gray_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_wool_slab matches 1.. run function sacks:ui/row {i:1529}
execute if score @s sack.light_gray_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_wool_stairs matches 1.. run function sacks:ui/row {i:1545}
execute if score @s sack.light_gray_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_concrete_slab matches 1.. run function sacks:ui/row {i:392}
execute if score @s sack.lime_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_concrete_stairs matches 1.. run function sacks:ui/row {i:408}
execute if score @s sack.lime_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_stained_glass matches 1.. run function sacks:ui/row {i:1253}
execute if score @s sack.lime_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_stained_glass_pane matches 1.. run function sacks:ui/row {i:1269}
execute if score @s sack.lime_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_wool_slab matches 1.. run function sacks:ui/row {i:1530}
execute if score @s sack.lime_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_wool_stairs matches 1.. run function sacks:ui/row {i:1546}
execute if score @s sack.lime_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_concrete_slab matches 1.. run function sacks:ui/row {i:393}
execute if score @s sack.magenta_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_concrete_stairs matches 1.. run function sacks:ui/row {i:409}
execute if score @s sack.magenta_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_stained_glass matches 1.. run function sacks:ui/row {i:1254}
execute if score @s sack.magenta_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_stained_glass_pane matches 1.. run function sacks:ui/row {i:1270}
execute if score @s sack.magenta_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_wool_slab matches 1.. run function sacks:ui/row {i:1531}
execute if score @s sack.magenta_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_wool_stairs matches 1.. run function sacks:ui/row {i:1547}
execute if score @s sack.magenta_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_hanging_sign matches 1.. run function sacks:ui/row {i:729}
execute if score @s sack.mangrove_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_shelf matches 1.. run function sacks:ui/row {i:1169}
execute if score @s sack.mangrove_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_sign matches 1.. run function sacks:ui/row {i:1189}
execute if score @s sack.mangrove_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_slab matches 1.. run function sacks:ui/row {i:1205}
execute if score @s sack.mangrove_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_stairs matches 1.. run function sacks:ui/row {i:1284}
execute if score @s sack.mangrove_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.melon_seeds matches 1.. run function sacks:ui/row {i:851}
execute if score @s sack.melon_seeds matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.melon_slice matches 1.. run function sacks:ui/row {i:73}
execute if score @s sack.melon_slice matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.miner_pottery_sherd matches 1.. run function sacks:ui/row {i:854}
execute if score @s sack.miner_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_cobblestone_slab matches 1.. run function sacks:ui/row {i:861}
execute if score @s sack.mossy_cobblestone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_cobblestone_stairs matches 1.. run function sacks:ui/row {i:862}
execute if score @s sack.mossy_cobblestone_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_stone_brick_slab matches 1.. run function sacks:ui/row {i:864}
execute if score @s sack.mossy_stone_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_stone_brick_stairs matches 1.. run function sacks:ui/row {i:865}
execute if score @s sack.mossy_stone_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_stone_brick_wall matches 1.. run function sacks:ui/row {i:866}
execute if score @s sack.mossy_stone_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_stone_bricks matches 1.. run function sacks:ui/row {i:867}
execute if score @s sack.mossy_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mourner_pottery_sherd matches 1.. run function sacks:ui/row {i:868}
execute if score @s sack.mourner_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mud_brick_slab matches 1.. run function sacks:ui/row {i:869}
execute if score @s sack.mud_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mud_brick_stairs matches 1.. run function sacks:ui/row {i:870}
execute if score @s sack.mud_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mushroom_stem matches 1.. run function sacks:ui/row {i:878}
execute if score @s sack.mushroom_stem matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mushroom_stew matches 1.. run function sacks:ui/row {i:879}
execute if score @s sack.mushroom_stew matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nautilus_shell matches 1.. run function sacks:ui/row {i:906}
execute if score @s sack.nautilus_shell matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick_slab matches 1.. run function sacks:ui/row {i:909}
execute if score @s sack.nether_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick_stairs matches 1.. run function sacks:ui/row {i:911}
execute if score @s sack.nether_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_sprouts matches 1.. run function sacks:ui/row {i:919}
execute if score @s sack.nether_sprouts matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_star matches 1.. run function sacks:ui/row {i:920}
execute if score @s sack.nether_star matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_scrap matches 1.. run function sacks:ui/row {i:933}
execute if score @s sack.netherite_scrap matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_shovel matches 1.. run function sacks:ui/row {i:934}
execute if score @s sack.netherite_shovel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_spear matches 1.. run function sacks:ui/row {i:935}
execute if score @s sack.netherite_spear matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_sword matches 1.. run function sacks:ui/row {i:936}
execute if score @s sack.netherite_sword matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_hanging_sign matches 1.. run function sacks:ui/row {i:730}
execute if score @s sack.oak_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_sapling matches 1.. run function sacks:ui/row {i:56}
execute if score @s sack.oak_sapling matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_shelf matches 1.. run function sacks:ui/row {i:1170}
execute if score @s sack.oak_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_sign matches 1.. run function sacks:ui/row {i:1190}
execute if score @s sack.oak_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_slab matches 1.. run function sacks:ui/row {i:1206}
execute if score @s sack.oak_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_stairs matches 1.. run function sacks:ui/row {i:1285}
execute if score @s sack.oak_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_concrete_slab matches 1.. run function sacks:ui/row {i:394}
execute if score @s sack.orange_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_concrete_stairs matches 1.. run function sacks:ui/row {i:410}
execute if score @s sack.orange_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_stained_glass matches 1.. run function sacks:ui/row {i:1255}
execute if score @s sack.orange_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_stained_glass_pane matches 1.. run function sacks:ui/row {i:1271}
execute if score @s sack.orange_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_wool_slab matches 1.. run function sacks:ui/row {i:1532}
execute if score @s sack.orange_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_wool_stairs matches 1.. run function sacks:ui/row {i:1548}
execute if score @s sack.orange_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_golem_statue matches 1.. run function sacks:ui/row {i:956}
execute if score @s sack.oxidized_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_cut_copper_slab matches 1.. run function sacks:ui/row {i:961}
execute if score @s sack.oxidized_cut_copper_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_cut_copper_stairs matches 1.. run function sacks:ui/row {i:962}
execute if score @s sack.oxidized_cut_copper_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.packed_ice_brick_slab matches 1.. run function sacks:ui/row {i:965}
execute if score @s sack.packed_ice_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.packed_ice_brick_stairs matches 1.. run function sacks:ui/row {i:966}
execute if score @s sack.packed_ice_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_hanging_sign matches 1.. run function sacks:ui/row {i:731}
execute if score @s sack.pale_oak_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_sapling matches 1.. run function sacks:ui/row {i:63}
execute if score @s sack.pale_oak_sapling matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_shelf matches 1.. run function sacks:ui/row {i:1171}
execute if score @s sack.pale_oak_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_sign matches 1.. run function sacks:ui/row {i:1191}
execute if score @s sack.pale_oak_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_slab matches 1.. run function sacks:ui/row {i:1207}
execute if score @s sack.pale_oak_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_stairs matches 1.. run function sacks:ui/row {i:1286}
execute if score @s sack.pale_oak_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_concrete_slab matches 1.. run function sacks:ui/row {i:395}
execute if score @s sack.pink_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_concrete_stairs matches 1.. run function sacks:ui/row {i:411}
execute if score @s sack.pink_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_stained_glass matches 1.. run function sacks:ui/row {i:1256}
execute if score @s sack.pink_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_stained_glass_pane matches 1.. run function sacks:ui/row {i:1272}
execute if score @s sack.pink_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_wool_slab matches 1.. run function sacks:ui/row {i:1533}
execute if score @s sack.pink_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_wool_stairs matches 1.. run function sacks:ui/row {i:1549}
execute if score @s sack.pink_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.plenty_pottery_sherd matches 1.. run function sacks:ui/row {i:997}
execute if score @s sack.plenty_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_andesite_slab matches 1.. run function sacks:ui/row {i:1001}
execute if score @s sack.polished_andesite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_andesite_stairs matches 1.. run function sacks:ui/row {i:1002}
execute if score @s sack.polished_andesite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_brick_slab matches 1.. run function sacks:ui/row {i:1005}
execute if score @s sack.polished_blackstone_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_brick_stairs matches 1.. run function sacks:ui/row {i:1006}
execute if score @s sack.polished_blackstone_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_slab matches 1.. run function sacks:ui/row {i:1011}
execute if score @s sack.polished_blackstone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_blackstone_stairs matches 1.. run function sacks:ui/row {i:1012}
execute if score @s sack.polished_blackstone_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_calcite_brick_slab matches 1.. run function sacks:ui/row {i:1015}
execute if score @s sack.polished_calcite_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_calcite_brick_stairs matches 1.. run function sacks:ui/row {i:1016}
execute if score @s sack.polished_calcite_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_calcite_slab matches 1.. run function sacks:ui/row {i:1019}
execute if score @s sack.polished_calcite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_calcite_stairs matches 1.. run function sacks:ui/row {i:1020}
execute if score @s sack.polished_calcite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_cinnabar_slab matches 1.. run function sacks:ui/row {i:1023}
execute if score @s sack.polished_cinnabar_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_cinnabar_stairs matches 1.. run function sacks:ui/row {i:1024}
execute if score @s sack.polished_cinnabar_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_deepslate_slab matches 1.. run function sacks:ui/row {i:1027}
execute if score @s sack.polished_deepslate_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_deepslate_stairs matches 1.. run function sacks:ui/row {i:1028}
execute if score @s sack.polished_deepslate_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_diorite_slab matches 1.. run function sacks:ui/row {i:1031}
execute if score @s sack.polished_diorite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_diorite_stairs matches 1.. run function sacks:ui/row {i:1032}
execute if score @s sack.polished_diorite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_granite_slab matches 1.. run function sacks:ui/row {i:1034}
execute if score @s sack.polished_granite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_granite_stairs matches 1.. run function sacks:ui/row {i:1035}
execute if score @s sack.polished_granite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_sulfur matches 1.. run function sacks:ui/row {i:1036}
execute if score @s sack.polished_sulfur matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_sulfur_slab matches 1.. run function sacks:ui/row {i:1037}
execute if score @s sack.polished_sulfur_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_sulfur_stairs matches 1.. run function sacks:ui/row {i:1038}
execute if score @s sack.polished_sulfur_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_sulfur_wall matches 1.. run function sacks:ui/row {i:1039}
execute if score @s sack.polished_sulfur_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_tuff_slab matches 1.. run function sacks:ui/row {i:1041}
execute if score @s sack.polished_tuff_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_tuff_stairs matches 1.. run function sacks:ui/row {i:1042}
execute if score @s sack.polished_tuff_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_hanging_sign matches 1.. run function sacks:ui/row {i:1050}
execute if score @s sack.poplar_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_sapling matches 1.. run function sacks:ui/row {i:1058}
execute if score @s sack.poplar_sapling matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_shelf matches 1.. run function sacks:ui/row {i:1059}
execute if score @s sack.poplar_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_sign matches 1.. run function sacks:ui/row {i:1060}
execute if score @s sack.poplar_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_slab matches 1.. run function sacks:ui/row {i:1061}
execute if score @s sack.poplar_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_stairs matches 1.. run function sacks:ui/row {i:1062}
execute if score @s sack.poplar_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.potent_sulfur matches 1.. run function sacks:ui/row {i:1069}
execute if score @s sack.potent_sulfur matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.powder_snow_bucket matches 1.. run function sacks:ui/row {i:1071}
execute if score @s sack.powder_snow_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_brick_slab matches 1.. run function sacks:ui/row {i:1086}
execute if score @s sack.prismarine_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_brick_stairs matches 1.. run function sacks:ui/row {i:1087}
execute if score @s sack.prismarine_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_shard matches 1.. run function sacks:ui/row {i:1090}
execute if score @s sack.prismarine_shard matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_slab matches 1.. run function sacks:ui/row {i:1091}
execute if score @s sack.prismarine_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_stairs matches 1.. run function sacks:ui/row {i:1092}
execute if score @s sack.prismarine_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prize_pottery_sherd matches 1.. run function sacks:ui/row {i:1094}
execute if score @s sack.prize_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pumpkin_seeds matches 1.. run function sacks:ui/row {i:1098}
execute if score @s sack.pumpkin_seeds matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_concrete_slab matches 1.. run function sacks:ui/row {i:396}
execute if score @s sack.purple_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_concrete_stairs matches 1.. run function sacks:ui/row {i:412}
execute if score @s sack.purple_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_stained_glass matches 1.. run function sacks:ui/row {i:1257}
execute if score @s sack.purple_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_stained_glass_pane matches 1.. run function sacks:ui/row {i:1273}
execute if score @s sack.purple_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_wool_slab matches 1.. run function sacks:ui/row {i:1534}
execute if score @s sack.purple_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_wool_stairs matches 1.. run function sacks:ui/row {i:1550}
execute if score @s sack.purple_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purpur_slab matches 1.. run function sacks:ui/row {i:1101}
execute if score @s sack.purpur_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purpur_stairs matches 1.. run function sacks:ui/row {i:1102}
execute if score @s sack.purpur_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.quartz_slab matches 1.. run function sacks:ui/row {i:1107}
execute if score @s sack.quartz_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.quartz_stairs matches 1.. run function sacks:ui/row {i:1108}
execute if score @s sack.quartz_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.rabbit_stew matches 1.. run function sacks:ui/row {i:1111}
execute if score @s sack.rabbit_stew matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.rabbit_foot matches 1.. run function sacks:ui/row {i:1110}
execute if score @s sack.rabbit_foot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.salmon matches 1.. run function sacks:ui/row {i:1139}
execute if score @s sack.salmon matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_concrete_slab matches 1.. run function sacks:ui/row {i:397}
execute if score @s sack.red_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_concrete_stairs matches 1.. run function sacks:ui/row {i:413}
execute if score @s sack.red_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_nether_brick_slab matches 1.. run function sacks:ui/row {i:910}
execute if score @s sack.red_nether_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_nether_brick_stairs matches 1.. run function sacks:ui/row {i:912}
execute if score @s sack.red_nether_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_sand matches 1.. run function sacks:ui/row {i:39}
execute if score @s sack.red_sand matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_sandstone matches 1.. run function sacks:ui/row {i:11}
execute if score @s sack.red_sandstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_sandstone_slab matches 1.. run function sacks:ui/row {i:1141}
execute if score @s sack.red_sandstone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_sandstone_stairs matches 1.. run function sacks:ui/row {i:1143}
execute if score @s sack.red_sandstone_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_sandstone_wall matches 1.. run function sacks:ui/row {i:1145}
execute if score @s sack.red_sandstone_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_shrub matches 1.. run function sacks:ui/row {i:1179}
execute if score @s sack.red_shrub matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_stained_glass matches 1.. run function sacks:ui/row {i:1258}
execute if score @s sack.red_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_stained_glass_pane matches 1.. run function sacks:ui/row {i:1274}
execute if score @s sack.red_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_wool_slab matches 1.. run function sacks:ui/row {i:1535}
execute if score @s sack.red_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_wool_stairs matches 1.. run function sacks:ui/row {i:1551}
execute if score @s sack.red_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.resin_brick_slab matches 1.. run function sacks:ui/row {i:1127}
execute if score @s sack.resin_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.resin_brick_stairs matches 1.. run function sacks:ui/row {i:1128}
execute if score @s sack.resin_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.saddle matches 1.. run function sacks:ui/row {i:1138}
execute if score @s sack.saddle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sand matches 1.. run function sacks:ui/row {i:38}
execute if score @s sack.sand matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sandstone matches 1.. run function sacks:ui/row {i:10}
execute if score @s sack.sandstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sandstone_slab matches 1.. run function sacks:ui/row {i:1142}
execute if score @s sack.sandstone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sandstone_stairs matches 1.. run function sacks:ui/row {i:1144}
execute if score @s sack.sandstone_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sandstone_wall matches 1.. run function sacks:ui/row {i:1146}
execute if score @s sack.sandstone_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.savanna_village_map matches 1.. run function sacks:ui/row {i:1147}
execute if score @s sack.savanna_village_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.scaffolding matches 1.. run function sacks:ui/row {i:1148}
execute if score @s sack.scaffolding matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.scrape_pottery_sherd matches 1.. run function sacks:ui/row {i:1149}
execute if score @s sack.scrape_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sculk matches 1.. run function sacks:ui/row {i:1150}
execute if score @s sack.sculk matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sculk_catalyst matches 1.. run function sacks:ui/row {i:1151}
execute if score @s sack.sculk_catalyst matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sculk_sensor matches 1.. run function sacks:ui/row {i:1152}
execute if score @s sack.sculk_sensor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sculk_shrieker matches 1.. run function sacks:ui/row {i:1153}
execute if score @s sack.sculk_shrieker matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sculk_vein matches 1.. run function sacks:ui/row {i:1154}
execute if score @s sack.sculk_vein matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sea_lantern matches 1.. run function sacks:ui/row {i:1155}
execute if score @s sack.sea_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sea_pickle matches 1.. run function sacks:ui/row {i:1156}
execute if score @s sack.sea_pickle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.seagrass matches 1.. run function sacks:ui/row {i:1157}
execute if score @s sack.seagrass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sheaf_pottery_sherd matches 1.. run function sacks:ui/row {i:1160}
execute if score @s sack.sheaf_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.shears matches 1.. run function sacks:ui/row {i:1161}
execute if score @s sack.shears matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.shelf_mushroom matches 1.. run function sacks:ui/row {i:1174}
execute if score @s sack.shelf_mushroom matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.shelter_pottery_sherd matches 1.. run function sacks:ui/row {i:1175}
execute if score @s sack.shelter_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.short_dry_grass matches 1.. run function sacks:ui/row {i:1176}
execute if score @s sack.short_dry_grass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.short_grass matches 1.. run function sacks:ui/row {i:1177}
execute if score @s sack.short_grass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.shroomlight matches 1.. run function sacks:ui/row {i:1178}
execute if score @s sack.shroomlight matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.shulker_box matches 1.. run function sacks:ui/row {i:1180}
execute if score @s sack.shulker_box matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.shulker_shell matches 1.. run function sacks:ui/row {i:1181}
execute if score @s sack.shulker_shell matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.skeleton_skull matches 1.. run function sacks:ui/row {i:1195}
execute if score @s sack.skeleton_skull matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.skull_pottery_sherd matches 1.. run function sacks:ui/row {i:1197}
execute if score @s sack.skull_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.slime_ball matches 1.. run function sacks:ui/row {i:88}
execute if score @s sack.slime_ball matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.slime_block matches 1.. run function sacks:ui/row {i:1210}
execute if score @s sack.slime_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.small_amethyst_bud matches 1.. run function sacks:ui/row {i:1211}
execute if score @s sack.small_amethyst_bud matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.small_dripleaf matches 1.. run function sacks:ui/row {i:1212}
execute if score @s sack.small_dripleaf matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.smoker matches 1.. run function sacks:ui/row {i:1214}
execute if score @s sack.smoker matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_basalt matches 1.. run function sacks:ui/row {i:1215}
execute if score @s sack.smooth_basalt matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_quartz matches 1.. run function sacks:ui/row {i:1216}
execute if score @s sack.smooth_quartz matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_quartz_slab matches 1.. run function sacks:ui/row {i:1217}
execute if score @s sack.smooth_quartz_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_quartz_stairs matches 1.. run function sacks:ui/row {i:1218}
execute if score @s sack.smooth_quartz_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_red_sandstone matches 1.. run function sacks:ui/row {i:1219}
execute if score @s sack.smooth_red_sandstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_red_sandstone_slab matches 1.. run function sacks:ui/row {i:1220}
execute if score @s sack.smooth_red_sandstone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_red_sandstone_stairs matches 1.. run function sacks:ui/row {i:1221}
execute if score @s sack.smooth_red_sandstone_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_sandstone matches 1.. run function sacks:ui/row {i:1222}
execute if score @s sack.smooth_sandstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_sandstone_slab matches 1.. run function sacks:ui/row {i:1223}
execute if score @s sack.smooth_sandstone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_sandstone_stairs matches 1.. run function sacks:ui/row {i:1224}
execute if score @s sack.smooth_sandstone_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_stone matches 1.. run function sacks:ui/row {i:30}
execute if score @s sack.smooth_stone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.smooth_stone_slab matches 1.. run function sacks:ui/row {i:1225}
execute if score @s sack.smooth_stone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sniffer_egg matches 1.. run function sacks:ui/row {i:1226}
execute if score @s sack.sniffer_egg matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.snort_pottery_sherd matches 1.. run function sacks:ui/row {i:1227}
execute if score @s sack.snort_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.snow matches 1.. run function sacks:ui/row {i:1229}
execute if score @s sack.snow matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.snowball matches 1.. run function sacks:ui/row {i:43}
execute if score @s sack.snowball matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.snowy_village_map matches 1.. run function sacks:ui/row {i:1235}
execute if score @s sack.snowy_village_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.soul_campfire matches 1.. run function sacks:ui/row {i:1236}
execute if score @s sack.soul_campfire matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.soul_lantern matches 1.. run function sacks:ui/row {i:1237}
execute if score @s sack.soul_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.soul_sand matches 1.. run function sacks:ui/row {i:97}
execute if score @s sack.soul_sand matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.soul_soil matches 1.. run function sacks:ui/row {i:98}
execute if score @s sack.soul_soil matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.soul_torch matches 1.. run function sacks:ui/row {i:1238}
execute if score @s sack.soul_torch matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spectral_arrow matches 1.. run function sacks:ui/row {i:1239}
execute if score @s sack.spectral_arrow matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spider_eye matches 1.. run function sacks:ui/row {i:86}
execute if score @s sack.spider_eye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.splash_potion matches 1.. run function sacks:ui/row {i:1241}
execute if score @s sack.splash_potion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sponge matches 1.. run function sacks:ui/row {i:1242}
execute if score @s sack.sponge matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spore_blossom matches 1.. run function sacks:ui/row {i:1243}
execute if score @s sack.spore_blossom matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_boat matches 1.. run function sacks:ui/row {i:184}
execute if score @s sack.spruce_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_chest_boat matches 1.. run function sacks:ui/row {i:303}
execute if score @s sack.spruce_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_button matches 1.. run function sacks:ui/row {i:242}
execute if score @s sack.spruce_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_door matches 1.. run function sacks:ui/row {i:557}
execute if score @s sack.spruce_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_fence matches 1.. run function sacks:ui/row {i:628}
execute if score @s sack.spruce_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_fence_gate matches 1.. run function sacks:ui/row {i:640}
execute if score @s sack.spruce_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_hanging_sign matches 1.. run function sacks:ui/row {i:732}
execute if score @s sack.spruce_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_leaves matches 1.. run function sacks:ui/row {i:826}
execute if score @s sack.spruce_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_log matches 1.. run function sacks:ui/row {i:45}
execute if score @s sack.spruce_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_planks matches 1.. run function sacks:ui/row {i:994}
execute if score @s sack.spruce_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_pressure_plate matches 1.. run function sacks:ui/row {i:1083}
execute if score @s sack.spruce_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_sapling matches 1.. run function sacks:ui/row {i:57}
execute if score @s sack.spruce_sapling matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_shelf matches 1.. run function sacks:ui/row {i:1172}
execute if score @s sack.spruce_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_sign matches 1.. run function sacks:ui/row {i:1192}
execute if score @s sack.spruce_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_slab matches 1.. run function sacks:ui/row {i:1208}
execute if score @s sack.spruce_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_stairs matches 1.. run function sacks:ui/row {i:1287}
execute if score @s sack.spruce_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_trapdoor matches 1.. run function sacks:ui/row {i:1364}
execute if score @s sack.spruce_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_wood matches 1.. run function sacks:ui/row {i:1489}
execute if score @s sack.spruce_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spyglass matches 1.. run function sacks:ui/row {i:1244}
execute if score @s sack.spyglass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cooked_beef matches 1.. run function sacks:ui/row {i:417}
execute if score @s sack.cooked_beef matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stick matches 1.. run function sacks:ui/row {i:54}
execute if score @s sack.stick matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sticky_piston matches 1.. run function sacks:ui/row {i:1291}
execute if score @s sack.sticky_piston matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone matches 1.. run function sacks:ui/row {i:2}
execute if score @s sack.stone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_axe matches 1.. run function sacks:ui/row {i:1292}
execute if score @s sack.stone_axe matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.stone_hoe matches 1.. run function sacks:ui/row {i:1298}
execute if score @s sack.stone_hoe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_pickaxe matches 1.. run function sacks:ui/row {i:1299}
execute if score @s sack.stone_pickaxe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_pressure_plate matches 1.. run function sacks:ui/row {i:1300}
execute if score @s sack.stone_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_shovel matches 1.. run function sacks:ui/row {i:1301}
execute if score @s sack.stone_shovel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_slab matches 1.. run function sacks:ui/row {i:1302}
execute if score @s sack.stone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_spear matches 1.. run function sacks:ui/row {i:1303}
execute if score @s sack.stone_spear matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_stairs matches 1.. run function sacks:ui/row {i:1304}
execute if score @s sack.stone_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_sword matches 1.. run function sacks:ui/row {i:1305}
execute if score @s sack.stone_sword matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stonecutter matches 1.. run function sacks:ui/row {i:1306}
execute if score @s sack.stonecutter matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.straw_bed matches 1.. run function sacks:ui/row {i:1307}
execute if score @s sack.straw_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.string matches 1.. run function sacks:ui/row {i:84}
execute if score @s sack.string matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_acacia_log matches 1.. run function sacks:ui/row {i:836}
execute if score @s sack.stripped_acacia_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_acacia_wood matches 1.. run function sacks:ui/row {i:1490}
execute if score @s sack.stripped_acacia_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_birch_log matches 1.. run function sacks:ui/row {i:837}
execute if score @s sack.stripped_birch_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_birch_wood matches 1.. run function sacks:ui/row {i:1491}
execute if score @s sack.stripped_birch_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_cherry_log matches 1.. run function sacks:ui/row {i:838}
execute if score @s sack.stripped_cherry_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_cherry_wood matches 1.. run function sacks:ui/row {i:1492}
execute if score @s sack.stripped_cherry_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_crimson_hyphae matches 1.. run function sacks:ui/row {i:768}
execute if score @s sack.stripped_crimson_hyphae matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_crimson_stem matches 1.. run function sacks:ui/row {i:1289}
execute if score @s sack.stripped_crimson_stem matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_dark_oak_log matches 1.. run function sacks:ui/row {i:839}
execute if score @s sack.stripped_dark_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_dark_oak_wood matches 1.. run function sacks:ui/row {i:1493}
execute if score @s sack.stripped_dark_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_jungle_log matches 1.. run function sacks:ui/row {i:840}
execute if score @s sack.stripped_jungle_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_jungle_wood matches 1.. run function sacks:ui/row {i:1494}
execute if score @s sack.stripped_jungle_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_mangrove_log matches 1.. run function sacks:ui/row {i:841}
execute if score @s sack.stripped_mangrove_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_mangrove_wood matches 1.. run function sacks:ui/row {i:1495}
execute if score @s sack.stripped_mangrove_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_oak_log matches 1.. run function sacks:ui/row {i:842}
execute if score @s sack.stripped_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_oak_wood matches 1.. run function sacks:ui/row {i:1496}
execute if score @s sack.stripped_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_pale_oak_log matches 1.. run function sacks:ui/row {i:843}
execute if score @s sack.stripped_pale_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_pale_oak_wood matches 1.. run function sacks:ui/row {i:1497}
execute if score @s sack.stripped_pale_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_poplar_log matches 1.. run function sacks:ui/row {i:1055}
execute if score @s sack.stripped_poplar_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_poplar_wood matches 1.. run function sacks:ui/row {i:1065}
execute if score @s sack.stripped_poplar_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_spruce_log matches 1.. run function sacks:ui/row {i:844}
execute if score @s sack.stripped_spruce_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_spruce_wood matches 1.. run function sacks:ui/row {i:1498}
execute if score @s sack.stripped_spruce_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_warped_hyphae matches 1.. run function sacks:ui/row {i:769}
execute if score @s sack.stripped_warped_hyphae matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_warped_stem matches 1.. run function sacks:ui/row {i:1290}
execute if score @s sack.stripped_warped_stem matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sugar matches 1.. run function sacks:ui/row {i:1308}
execute if score @s sack.sugar matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sugar_cane matches 1.. run function sacks:ui/row {i:72}
execute if score @s sack.sugar_cane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur matches 1.. run function sacks:ui/row {i:1309}
execute if score @s sack.sulfur matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_brick_slab matches 1.. run function sacks:ui/row {i:1310}
execute if score @s sack.sulfur_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_brick_stairs matches 1.. run function sacks:ui/row {i:1311}
execute if score @s sack.sulfur_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_brick_wall matches 1.. run function sacks:ui/row {i:1312}
execute if score @s sack.sulfur_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_bricks matches 1.. run function sacks:ui/row {i:1313}
execute if score @s sack.sulfur_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_slab matches 1.. run function sacks:ui/row {i:1315}
execute if score @s sack.sulfur_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_spike matches 1.. run function sacks:ui/row {i:1316}
execute if score @s sack.sulfur_spike matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_stairs matches 1.. run function sacks:ui/row {i:1317}
execute if score @s sack.sulfur_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_wall matches 1.. run function sacks:ui/row {i:1318}
execute if score @s sack.sulfur_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sunflower matches 1.. run function sacks:ui/row {i:1319}
execute if score @s sack.sunflower matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.suspicious_gravel matches 1.. run function sacks:ui/row {i:1320}
execute if score @s sack.suspicious_gravel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.suspicious_sand matches 1.. run function sacks:ui/row {i:1321}
execute if score @s sack.suspicious_sand matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.suspicious_stew matches 1.. run function sacks:ui/row {i:1322}
execute if score @s sack.suspicious_stew matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.swamp_hut_map matches 1.. run function sacks:ui/row {i:1323}
execute if score @s sack.swamp_hut_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sweet_berries matches 1.. run function sacks:ui/row {i:76}
execute if score @s sack.sweet_berries matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.torchflower_seeds matches 1.. run function sacks:ui/row {i:1352}
execute if score @s sack.torchflower_seeds matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_brick_slab matches 1.. run function sacks:ui/row {i:1375}
execute if score @s sack.tuff_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_brick_stairs matches 1.. run function sacks:ui/row {i:1376}
execute if score @s sack.tuff_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_slab matches 1.. run function sacks:ui/row {i:1379}
execute if score @s sack.tuff_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tuff_stairs matches 1.. run function sacks:ui/row {i:1380}
execute if score @s sack.tuff_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.turtle_scute matches 1.. run function sacks:ui/row {i:1388}
execute if score @s sack.turtle_scute matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.turtle_helmet matches 1.. run function sacks:ui/row {i:1387}
execute if score @s sack.turtle_helmet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_fungus_on_a_stick matches 1.. run function sacks:ui/row {i:666}
execute if score @s sack.warped_fungus_on_a_stick matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_hanging_sign matches 1.. run function sacks:ui/row {i:733}
execute if score @s sack.warped_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.waxed_copper_golem_statue matches 1.. run function sacks:ui/row {i:1404}
execute if score @s sack.waxed_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_cut_copper_slab matches 1.. run function sacks:ui/row {i:1409}
execute if score @s sack.waxed_cut_copper_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1410}
execute if score @s sack.waxed_cut_copper_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_golem_statue matches 1.. run function sacks:ui/row {i:1418}
execute if score @s sack.waxed_exposed_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_cut_copper_slab matches 1.. run function sacks:ui/row {i:1423}
execute if score @s sack.waxed_exposed_cut_copper_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1424}
execute if score @s sack.waxed_exposed_cut_copper_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_golem_statue matches 1.. run function sacks:ui/row {i:1434}
execute if score @s sack.waxed_oxidized_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_cut_copper_slab matches 1.. run function sacks:ui/row {i:1439}
execute if score @s sack.waxed_oxidized_cut_copper_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1440}
execute if score @s sack.waxed_oxidized_cut_copper_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_golem_statue matches 1.. run function sacks:ui/row {i:1449}
execute if score @s sack.waxed_weathered_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_cut_copper_slab matches 1.. run function sacks:ui/row {i:1454}
execute if score @s sack.waxed_weathered_cut_copper_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1455}
execute if score @s sack.waxed_weathered_cut_copper_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_golem_statue matches 1.. run function sacks:ui/row {i:1465}
execute if score @s sack.weathered_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_cut_copper_slab matches 1.. run function sacks:ui/row {i:1470}
execute if score @s sack.weathered_cut_copper_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1471}
execute if score @s sack.weathered_cut_copper_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wet_sponge matches 1.. run function sacks:ui/row {i:1474}
execute if score @s sack.wet_sponge matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wheat_seeds matches 1.. run function sacks:ui/row {i:66}
execute if score @s sack.wheat_seeds matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_concrete_slab matches 1.. run function sacks:ui/row {i:398}
execute if score @s sack.white_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_concrete_stairs matches 1.. run function sacks:ui/row {i:414}
execute if score @s sack.white_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_stained_glass matches 1.. run function sacks:ui/row {i:1259}
execute if score @s sack.white_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_stained_glass_pane matches 1.. run function sacks:ui/row {i:1275}
execute if score @s sack.white_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_wool_slab matches 1.. run function sacks:ui/row {i:1536}
execute if score @s sack.white_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_wool_stairs matches 1.. run function sacks:ui/row {i:1552}
execute if score @s sack.white_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wither_skeleton_skull matches 1.. run function sacks:ui/row {i:1479}
execute if score @s sack.wither_skeleton_skull matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wooden_shovel matches 1.. run function sacks:ui/row {i:1502}
execute if score @s sack.wooden_shovel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wooden_spear matches 1.. run function sacks:ui/row {i:1503}
execute if score @s sack.wooden_spear matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wooden_sword matches 1.. run function sacks:ui/row {i:1504}
execute if score @s sack.wooden_sword matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_concrete_slab matches 1.. run function sacks:ui/row {i:399}
execute if score @s sack.yellow_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_concrete_stairs matches 1.. run function sacks:ui/row {i:415}
execute if score @s sack.yellow_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_stained_glass matches 1.. run function sacks:ui/row {i:1260}
execute if score @s sack.yellow_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_stained_glass_pane matches 1.. run function sacks:ui/row {i:1276}
execute if score @s sack.yellow_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_wool_slab matches 1.. run function sacks:ui/row {i:1537}
execute if score @s sack.yellow_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_wool_stairs matches 1.. run function sacks:ui/row {i:1553}
execute if score @s sack.yellow_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with S.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
