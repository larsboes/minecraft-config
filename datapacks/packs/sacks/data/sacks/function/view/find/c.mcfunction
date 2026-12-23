# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: C","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.abandoned_camp_map matches 1.. run function sacks:ui/row {i:109}
execute if score @s sack.abandoned_camp_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_chest_boat matches 1.. run function sacks:ui/row {i:295}
execute if score @s sack.acacia_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.amethyst_cluster matches 1.. run function sacks:ui/row {i:113}
execute if score @s sack.amethyst_cluster matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_chest_raft matches 1.. run function sacks:ui/row {i:305}
execute if score @s sack.bamboo_chest_raft matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_chest_boat matches 1.. run function sacks:ui/row {i:296}
execute if score @s sack.birch_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.coal_block matches 1.. run function sacks:ui/row {i:337}
execute if score @s sack.coal_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_block matches 1.. run function sacks:ui/row {i:427}
execute if score @s sack.copper_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raw_copper_block matches 1.. run function sacks:ui/row {i:1115}
execute if score @s sack.raw_copper_block matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.brain_coral matches 1.. run function sacks:ui/row {i:192}
execute if score @s sack.brain_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brain_coral_block matches 1.. run function sacks:ui/row {i:193}
execute if score @s sack.brain_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brain_coral_fan matches 1.. run function sacks:ui/row {i:194}
execute if score @s sack.brain_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.bubble_coral matches 1.. run function sacks:ui/row {i:205}
execute if score @s sack.bubble_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bubble_coral_block matches 1.. run function sacks:ui/row {i:206}
execute if score @s sack.bubble_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bubble_coral_fan matches 1.. run function sacks:ui/row {i:207}
execute if score @s sack.bubble_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cod_bucket matches 1.. run function sacks:ui/row {i:348}
execute if score @s sack.cod_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sulfur_cube_bucket matches 1.. run function sacks:ui/row {i:1314}
execute if score @s sack.sulfur_cube_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_ancient_city_map matches 1.. run function sacks:ui/row {i:226}
execute if score @s sack.buried_ancient_city_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_trial_chambers_map matches 1.. run function sacks:ui/row {i:229}
execute if score @s sack.buried_trial_chambers_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cactus matches 1.. run function sacks:ui/row {i:79}
execute if score @s sack.cactus matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cactus_flower matches 1.. run function sacks:ui/row {i:244}
execute if score @s sack.cactus_flower matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cake matches 1.. run function sacks:ui/row {i:245}
execute if score @s sack.cake matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.calcite matches 1.. run function sacks:ui/row {i:8}
execute if score @s sack.calcite matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.calcite_pillar matches 1.. run function sacks:ui/row {i:246}
execute if score @s sack.calcite_pillar matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.calcite_slab matches 1.. run function sacks:ui/row {i:247}
execute if score @s sack.calcite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.calcite_stairs matches 1.. run function sacks:ui/row {i:248}
execute if score @s sack.calcite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.calcite_wall matches 1.. run function sacks:ui/row {i:249}
execute if score @s sack.calcite_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.calibrated_sculk_sensor matches 1.. run function sacks:ui/row {i:250}
execute if score @s sack.calibrated_sculk_sensor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.campfire matches 1.. run function sacks:ui/row {i:251}
execute if score @s sack.campfire matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.candle matches 1.. run function sacks:ui/row {i:255}
execute if score @s sack.candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.carrot matches 1.. run function sacks:ui/row {i:67}
execute if score @s sack.carrot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.carrot_on_a_stick matches 1.. run function sacks:ui/row {i:285}
execute if score @s sack.carrot_on_a_stick matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cartography_table matches 1.. run function sacks:ui/row {i:286}
execute if score @s sack.cartography_table matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.carved_pumpkin matches 1.. run function sacks:ui/row {i:287}
execute if score @s sack.carved_pumpkin matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cauldron matches 1.. run function sacks:ui/row {i:288}
execute if score @s sack.cauldron matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chain_command_block matches 1.. run function sacks:ui/row {i:289}
execute if score @s sack.chain_command_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chainmail_boots matches 1.. run function sacks:ui/row {i:290}
execute if score @s sack.chainmail_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chainmail_chestplate matches 1.. run function sacks:ui/row {i:291}
execute if score @s sack.chainmail_chestplate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chainmail_helmet matches 1.. run function sacks:ui/row {i:292}
execute if score @s sack.chainmail_helmet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chainmail_leggings matches 1.. run function sacks:ui/row {i:293}
execute if score @s sack.chainmail_leggings matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.charcoal matches 1.. run function sacks:ui/row {i:32}
execute if score @s sack.charcoal matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_boat matches 1.. run function sacks:ui/row {i:178}
execute if score @s sack.cherry_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_chest_boat matches 1.. run function sacks:ui/row {i:297}
execute if score @s sack.cherry_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_button matches 1.. run function sacks:ui/row {i:235}
execute if score @s sack.cherry_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_door matches 1.. run function sacks:ui/row {i:550}
execute if score @s sack.cherry_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_fence matches 1.. run function sacks:ui/row {i:621}
execute if score @s sack.cherry_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_fence_gate matches 1.. run function sacks:ui/row {i:633}
execute if score @s sack.cherry_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_hanging_sign matches 1.. run function sacks:ui/row {i:725}
execute if score @s sack.cherry_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_leaves matches 1.. run function sacks:ui/row {i:820}
execute if score @s sack.cherry_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_log matches 1.. run function sacks:ui/row {i:51}
execute if score @s sack.cherry_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_planks matches 1.. run function sacks:ui/row {i:987}
execute if score @s sack.cherry_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_pressure_plate matches 1.. run function sacks:ui/row {i:1076}
execute if score @s sack.cherry_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.cherry_trapdoor matches 1.. run function sacks:ui/row {i:1357}
execute if score @s sack.cherry_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_wood matches 1.. run function sacks:ui/row {i:1483}
execute if score @s sack.cherry_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chest matches 1.. run function sacks:ui/row {i:294}
execute if score @s sack.chest matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chipped_anvil matches 1.. run function sacks:ui/row {i:307}
execute if score @s sack.chipped_anvil matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_bookshelf matches 1.. run function sacks:ui/row {i:308}
execute if score @s sack.chiseled_bookshelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_cinnabar matches 1.. run function sacks:ui/row {i:309}
execute if score @s sack.chiseled_cinnabar matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_copper matches 1.. run function sacks:ui/row {i:310}
execute if score @s sack.chiseled_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_deepslate matches 1.. run function sacks:ui/row {i:311}
execute if score @s sack.chiseled_deepslate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_nether_bricks matches 1.. run function sacks:ui/row {i:312}
execute if score @s sack.chiseled_nether_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_packed_ice matches 1.. run function sacks:ui/row {i:313}
execute if score @s sack.chiseled_packed_ice matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_polished_blackstone matches 1.. run function sacks:ui/row {i:314}
execute if score @s sack.chiseled_polished_blackstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_quartz_block matches 1.. run function sacks:ui/row {i:315}
execute if score @s sack.chiseled_quartz_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_red_sandstone matches 1.. run function sacks:ui/row {i:316}
execute if score @s sack.chiseled_red_sandstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_resin_bricks matches 1.. run function sacks:ui/row {i:317}
execute if score @s sack.chiseled_resin_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_sandstone matches 1.. run function sacks:ui/row {i:318}
execute if score @s sack.chiseled_sandstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_soulshale matches 1.. run function sacks:ui/row {i:319}
execute if score @s sack.chiseled_soulshale matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_stone_bricks matches 1.. run function sacks:ui/row {i:320}
execute if score @s sack.chiseled_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_sulfur matches 1.. run function sacks:ui/row {i:321}
execute if score @s sack.chiseled_sulfur matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_tuff matches 1.. run function sacks:ui/row {i:322}
execute if score @s sack.chiseled_tuff matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_tuff_bricks matches 1.. run function sacks:ui/row {i:323}
execute if score @s sack.chiseled_tuff_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chorus_flower matches 1.. run function sacks:ui/row {i:324}
execute if score @s sack.chorus_flower matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chorus_fruit matches 1.. run function sacks:ui/row {i:108}
execute if score @s sack.chorus_fruit matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chorus_plant matches 1.. run function sacks:ui/row {i:325}
execute if score @s sack.chorus_plant matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar matches 1.. run function sacks:ui/row {i:326}
execute if score @s sack.cinnabar matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_brick_slab matches 1.. run function sacks:ui/row {i:327}
execute if score @s sack.cinnabar_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_brick_stairs matches 1.. run function sacks:ui/row {i:328}
execute if score @s sack.cinnabar_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_brick_wall matches 1.. run function sacks:ui/row {i:329}
execute if score @s sack.cinnabar_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_bricks matches 1.. run function sacks:ui/row {i:330}
execute if score @s sack.cinnabar_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_slab matches 1.. run function sacks:ui/row {i:331}
execute if score @s sack.cinnabar_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_stairs matches 1.. run function sacks:ui/row {i:332}
execute if score @s sack.cinnabar_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cinnabar_wall matches 1.. run function sacks:ui/row {i:333}
execute if score @s sack.cinnabar_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.clay_ball matches 1.. run function sacks:ui/row {i:40}
execute if score @s sack.clay_ball matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.clay matches 1.. run function sacks:ui/row {i:334}
execute if score @s sack.clay matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.clock matches 1.. run function sacks:ui/row {i:335}
execute if score @s sack.clock matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.closed_eyeblossom matches 1.. run function sacks:ui/row {i:336}
execute if score @s sack.closed_eyeblossom matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.coal matches 1.. run function sacks:ui/row {i:15}
execute if score @s sack.coal matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.coal_ore matches 1.. run function sacks:ui/row {i:338}
execute if score @s sack.coal_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.coarse_dirt matches 1.. run function sacks:ui/row {i:34}
execute if score @s sack.coarse_dirt matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cobbled_deepslate matches 1.. run function sacks:ui/row {i:1}
execute if score @s sack.cobbled_deepslate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cobbled_deepslate_slab matches 1.. run function sacks:ui/row {i:340}
execute if score @s sack.cobbled_deepslate_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cobbled_deepslate_stairs matches 1.. run function sacks:ui/row {i:341}
execute if score @s sack.cobbled_deepslate_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cobbled_deepslate_wall matches 1.. run function sacks:ui/row {i:342}
execute if score @s sack.cobbled_deepslate_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cobblestone matches 1.. run function sacks:ui/row {i:0}
execute if score @s sack.cobblestone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cobblestone_slab matches 1.. run function sacks:ui/row {i:343}
execute if score @s sack.cobblestone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cobblestone_stairs matches 1.. run function sacks:ui/row {i:344}
execute if score @s sack.cobblestone_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cobblestone_wall matches 1.. run function sacks:ui/row {i:345}
execute if score @s sack.cobblestone_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cobweb matches 1.. run function sacks:ui/row {i:346}
execute if score @s sack.cobweb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cocoa_beans matches 1.. run function sacks:ui/row {i:75}
execute if score @s sack.cocoa_beans matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.compass matches 1.. run function sacks:ui/row {i:350}
execute if score @s sack.compass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.composter matches 1.. run function sacks:ui/row {i:351}
execute if score @s sack.composter matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.conduit matches 1.. run function sacks:ui/row {i:416}
execute if score @s sack.conduit matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cooked_chicken matches 1.. run function sacks:ui/row {i:418}
execute if score @s sack.cooked_chicken matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cooked_cod matches 1.. run function sacks:ui/row {i:419}
execute if score @s sack.cooked_cod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cooked_mutton matches 1.. run function sacks:ui/row {i:420}
execute if score @s sack.cooked_mutton matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cooked_porkchop matches 1.. run function sacks:ui/row {i:421}
execute if score @s sack.cooked_porkchop matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cooked_rabbit matches 1.. run function sacks:ui/row {i:422}
execute if score @s sack.cooked_rabbit matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cooked_salmon matches 1.. run function sacks:ui/row {i:423}
execute if score @s sack.cooked_salmon matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cookie matches 1.. run function sacks:ui/row {i:424}
execute if score @s sack.cookie matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_axe matches 1.. run function sacks:ui/row {i:425}
execute if score @s sack.copper_axe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_bars matches 1.. run function sacks:ui/row {i:426}
execute if score @s sack.copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_boots matches 1.. run function sacks:ui/row {i:428}
execute if score @s sack.copper_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_bulb matches 1.. run function sacks:ui/row {i:429}
execute if score @s sack.copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_chain matches 1.. run function sacks:ui/row {i:430}
execute if score @s sack.copper_chain matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_chest matches 1.. run function sacks:ui/row {i:431}
execute if score @s sack.copper_chest matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_chestplate matches 1.. run function sacks:ui/row {i:432}
execute if score @s sack.copper_chestplate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_door matches 1.. run function sacks:ui/row {i:433}
execute if score @s sack.copper_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_golem_statue matches 1.. run function sacks:ui/row {i:434}
execute if score @s sack.copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_grate matches 1.. run function sacks:ui/row {i:435}
execute if score @s sack.copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_helmet matches 1.. run function sacks:ui/row {i:436}
execute if score @s sack.copper_helmet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_hoe matches 1.. run function sacks:ui/row {i:437}
execute if score @s sack.copper_hoe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_horse_armor matches 1.. run function sacks:ui/row {i:438}
execute if score @s sack.copper_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_ingot matches 1.. run function sacks:ui/row {i:28}
execute if score @s sack.copper_ingot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_lantern matches 1.. run function sacks:ui/row {i:439}
execute if score @s sack.copper_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_leggings matches 1.. run function sacks:ui/row {i:440}
execute if score @s sack.copper_leggings matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_nautilus_armor matches 1.. run function sacks:ui/row {i:441}
execute if score @s sack.copper_nautilus_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_nugget matches 1.. run function sacks:ui/row {i:442}
execute if score @s sack.copper_nugget matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_ore matches 1.. run function sacks:ui/row {i:443}
execute if score @s sack.copper_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_pickaxe matches 1.. run function sacks:ui/row {i:444}
execute if score @s sack.copper_pickaxe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_shovel matches 1.. run function sacks:ui/row {i:445}
execute if score @s sack.copper_shovel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_spear matches 1.. run function sacks:ui/row {i:446}
execute if score @s sack.copper_spear matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_sword matches 1.. run function sacks:ui/row {i:447}
execute if score @s sack.copper_sword matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_torch matches 1.. run function sacks:ui/row {i:448}
execute if score @s sack.copper_torch matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_trapdoor matches 1.. run function sacks:ui/row {i:449}
execute if score @s sack.copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cornflower matches 1.. run function sacks:ui/row {i:450}
execute if score @s sack.cornflower matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_deepslate_bricks matches 1.. run function sacks:ui/row {i:451}
execute if score @s sack.cracked_deepslate_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_deepslate_tiles matches 1.. run function sacks:ui/row {i:452}
execute if score @s sack.cracked_deepslate_tiles matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_nether_bricks matches 1.. run function sacks:ui/row {i:453}
execute if score @s sack.cracked_nether_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_polished_blackstone_bricks matches 1.. run function sacks:ui/row {i:454}
execute if score @s sack.cracked_polished_blackstone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_stone_bricks matches 1.. run function sacks:ui/row {i:455}
execute if score @s sack.cracked_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crafter matches 1.. run function sacks:ui/row {i:456}
execute if score @s sack.crafter matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crafting_table matches 1.. run function sacks:ui/row {i:457}
execute if score @s sack.crafting_table matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.creaking_heart matches 1.. run function sacks:ui/row {i:458}
execute if score @s sack.creaking_heart matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.creeper_head matches 1.. run function sacks:ui/row {i:460}
execute if score @s sack.creeper_head matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_button matches 1.. run function sacks:ui/row {i:236}
execute if score @s sack.crimson_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_door matches 1.. run function sacks:ui/row {i:551}
execute if score @s sack.crimson_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_fence matches 1.. run function sacks:ui/row {i:622}
execute if score @s sack.crimson_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_fence_gate matches 1.. run function sacks:ui/row {i:634}
execute if score @s sack.crimson_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_fungus matches 1.. run function sacks:ui/row {i:664}
execute if score @s sack.crimson_fungus matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_hanging_sign matches 1.. run function sacks:ui/row {i:726}
execute if score @s sack.crimson_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_hyphae matches 1.. run function sacks:ui/row {i:767}
execute if score @s sack.crimson_hyphae matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_nylium matches 1.. run function sacks:ui/row {i:939}
execute if score @s sack.crimson_nylium matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_planks matches 1.. run function sacks:ui/row {i:988}
execute if score @s sack.crimson_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_pressure_plate matches 1.. run function sacks:ui/row {i:1077}
execute if score @s sack.crimson_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_roots matches 1.. run function sacks:ui/row {i:1134}
execute if score @s sack.crimson_roots matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.crimson_trapdoor matches 1.. run function sacks:ui/row {i:1358}
execute if score @s sack.crimson_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crossbow matches 1.. run function sacks:ui/row {i:461}
execute if score @s sack.crossbow matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crying_obsidian matches 1.. run function sacks:ui/row {i:106}
execute if score @s sack.crying_obsidian matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cut_copper matches 1.. run function sacks:ui/row {i:478}
execute if score @s sack.cut_copper matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.cyan_banner matches 1.. run function sacks:ui/row {i:132}
execute if score @s sack.cyan_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_bed matches 1.. run function sacks:ui/row {i:150}
execute if score @s sack.cyan_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_bundle matches 1.. run function sacks:ui/row {i:213}
execute if score @s sack.cyan_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_candle matches 1.. run function sacks:ui/row {i:256}
execute if score @s sack.cyan_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_carpet matches 1.. run function sacks:ui/row {i:272}
execute if score @s sack.cyan_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_concrete matches 1.. run function sacks:ui/row {i:355}
execute if score @s sack.cyan_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_concrete_powder matches 1.. run function sacks:ui/row {i:371}
execute if score @s sack.cyan_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_concrete_slab matches 1.. run function sacks:ui/row {i:387}
execute if score @s sack.cyan_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_concrete_stairs matches 1.. run function sacks:ui/row {i:403}
execute if score @s sack.cyan_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_cushion matches 1.. run function sacks:ui/row {i:465}
execute if score @s sack.cyan_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_dye matches 1.. run function sacks:ui/row {i:570}
execute if score @s sack.cyan_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_glazed_terracotta matches 1.. run function sacks:ui/row {i:676}
execute if score @s sack.cyan_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_harness matches 1.. run function sacks:ui/row {i:737}
execute if score @s sack.cyan_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_stained_glass matches 1.. run function sacks:ui/row {i:1248}
execute if score @s sack.cyan_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_stained_glass_pane matches 1.. run function sacks:ui/row {i:1264}
execute if score @s sack.cyan_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_terracotta matches 1.. run function sacks:ui/row {i:1332}
execute if score @s sack.cyan_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_wool matches 1.. run function sacks:ui/row {i:1509}
execute if score @s sack.cyan_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_wool_slab matches 1.. run function sacks:ui/row {i:1525}
execute if score @s sack.cyan_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_wool_stairs matches 1.. run function sacks:ui/row {i:1541}
execute if score @s sack.cyan_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_chest_boat matches 1.. run function sacks:ui/row {i:298}
execute if score @s sack.dark_oak_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.dead_fire_coral matches 1.. run function sacks:ui/row {i:499}
execute if score @s sack.dead_fire_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_fire_coral_block matches 1.. run function sacks:ui/row {i:500}
execute if score @s sack.dead_fire_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_fire_coral_fan matches 1.. run function sacks:ui/row {i:501}
execute if score @s sack.dead_fire_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_horn_coral matches 1.. run function sacks:ui/row {i:502}
execute if score @s sack.dead_horn_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_horn_coral_block matches 1.. run function sacks:ui/row {i:503}
execute if score @s sack.dead_horn_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_horn_coral_fan matches 1.. run function sacks:ui/row {i:504}
execute if score @s sack.dead_horn_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_tube_coral matches 1.. run function sacks:ui/row {i:505}
execute if score @s sack.dead_tube_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_tube_coral_block matches 1.. run function sacks:ui/row {i:506}
execute if score @s sack.dead_tube_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_tube_coral_fan matches 1.. run function sacks:ui/row {i:507}
execute if score @s sack.dead_tube_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_coal_ore matches 1.. run function sacks:ui/row {i:513}
execute if score @s sack.deepslate_coal_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_copper_ore matches 1.. run function sacks:ui/row {i:514}
execute if score @s sack.deepslate_copper_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_chestplate matches 1.. run function sacks:ui/row {i:531}
execute if score @s sack.diamond_chestplate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.end_crystal matches 1.. run function sacks:ui/row {i:592}
execute if score @s sack.end_crystal matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ender_chest matches 1.. run function sacks:ui/row {i:598}
execute if score @s sack.ender_chest matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.fire_charge matches 1.. run function sacks:ui/row {i:646}
execute if score @s sack.fire_charge matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.fire_coral matches 1.. run function sacks:ui/row {i:647}
execute if score @s sack.fire_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.fire_coral_block matches 1.. run function sacks:ui/row {i:648}
execute if score @s sack.fire_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.fire_coral_fan matches 1.. run function sacks:ui/row {i:649}
execute if score @s sack.fire_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_carrot matches 1.. run function sacks:ui/row {i:702}
execute if score @s sack.golden_carrot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_chestplate matches 1.. run function sacks:ui/row {i:703}
execute if score @s sack.golden_chestplate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_candle matches 1.. run function sacks:ui/row {i:257}
execute if score @s sack.gray_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_carpet matches 1.. run function sacks:ui/row {i:273}
execute if score @s sack.gray_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_concrete matches 1.. run function sacks:ui/row {i:356}
execute if score @s sack.gray_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_concrete_powder matches 1.. run function sacks:ui/row {i:372}
execute if score @s sack.gray_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_concrete_slab matches 1.. run function sacks:ui/row {i:388}
execute if score @s sack.gray_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_concrete_stairs matches 1.. run function sacks:ui/row {i:404}
execute if score @s sack.gray_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_cushion matches 1.. run function sacks:ui/row {i:466}
execute if score @s sack.gray_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_candle matches 1.. run function sacks:ui/row {i:258}
execute if score @s sack.green_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_carpet matches 1.. run function sacks:ui/row {i:274}
execute if score @s sack.green_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_concrete matches 1.. run function sacks:ui/row {i:357}
execute if score @s sack.green_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_concrete_powder matches 1.. run function sacks:ui/row {i:373}
execute if score @s sack.green_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_concrete_slab matches 1.. run function sacks:ui/row {i:389}
execute if score @s sack.green_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_concrete_stairs matches 1.. run function sacks:ui/row {i:405}
execute if score @s sack.green_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_cushion matches 1.. run function sacks:ui/row {i:467}
execute if score @s sack.green_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.heavy_core matches 1.. run function sacks:ui/row {i:754}
execute if score @s sack.heavy_core matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.horn_coral matches 1.. run function sacks:ui/row {i:762}
execute if score @s sack.horn_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.horn_coral_block matches 1.. run function sacks:ui/row {i:763}
execute if score @s sack.horn_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.horn_coral_fan matches 1.. run function sacks:ui/row {i:764}
execute if score @s sack.horn_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ice_crystal matches 1.. run function sacks:ui/row {i:774}
execute if score @s sack.ice_crystal matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_chiseled_stone_bricks matches 1.. run function sacks:ui/row {i:776}
execute if score @s sack.infested_chiseled_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_cobblestone matches 1.. run function sacks:ui/row {i:777}
execute if score @s sack.infested_cobblestone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_cracked_stone_bricks matches 1.. run function sacks:ui/row {i:778}
execute if score @s sack.infested_cracked_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_chain matches 1.. run function sacks:ui/row {i:787}
execute if score @s sack.iron_chain matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_chestplate matches 1.. run function sacks:ui/row {i:788}
execute if score @s sack.iron_chestplate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_chest_boat matches 1.. run function sacks:ui/row {i:299}
execute if score @s sack.jungle_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.leather_helmet matches 1.. run function sacks:ui/row {i:815}
execute if score @s sack.leather_helmet matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.light_gray_candle matches 1.. run function sacks:ui/row {i:260}
execute if score @s sack.light_gray_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_carpet matches 1.. run function sacks:ui/row {i:276}
execute if score @s sack.light_gray_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_concrete matches 1.. run function sacks:ui/row {i:359}
execute if score @s sack.light_gray_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_concrete_powder matches 1.. run function sacks:ui/row {i:375}
execute if score @s sack.light_gray_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_concrete_slab matches 1.. run function sacks:ui/row {i:391}
execute if score @s sack.light_gray_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_concrete_stairs matches 1.. run function sacks:ui/row {i:407}
execute if score @s sack.light_gray_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_cushion matches 1.. run function sacks:ui/row {i:469}
execute if score @s sack.light_gray_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_candle matches 1.. run function sacks:ui/row {i:261}
execute if score @s sack.lime_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_carpet matches 1.. run function sacks:ui/row {i:277}
execute if score @s sack.lime_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_concrete matches 1.. run function sacks:ui/row {i:360}
execute if score @s sack.lime_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_concrete_powder matches 1.. run function sacks:ui/row {i:376}
execute if score @s sack.lime_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_concrete_slab matches 1.. run function sacks:ui/row {i:392}
execute if score @s sack.lime_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_concrete_stairs matches 1.. run function sacks:ui/row {i:408}
execute if score @s sack.lime_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_cushion matches 1.. run function sacks:ui/row {i:470}
execute if score @s sack.lime_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_candle matches 1.. run function sacks:ui/row {i:262}
execute if score @s sack.magenta_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_carpet matches 1.. run function sacks:ui/row {i:278}
execute if score @s sack.magenta_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_concrete matches 1.. run function sacks:ui/row {i:361}
execute if score @s sack.magenta_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_concrete_powder matches 1.. run function sacks:ui/row {i:377}
execute if score @s sack.magenta_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_concrete_slab matches 1.. run function sacks:ui/row {i:393}
execute if score @s sack.magenta_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_concrete_stairs matches 1.. run function sacks:ui/row {i:409}
execute if score @s sack.magenta_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_cushion matches 1.. run function sacks:ui/row {i:471}
execute if score @s sack.magenta_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magma_cream matches 1.. run function sacks:ui/row {i:101}
execute if score @s sack.magma_cream matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_chest_boat matches 1.. run function sacks:ui/row {i:300}
execute if score @s sack.mangrove_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chest_minecart matches 1.. run function sacks:ui/row {i:304}
execute if score @s sack.chest_minecart matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.moss_carpet matches 1.. run function sacks:ui/row {i:859}
execute if score @s sack.moss_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_cobblestone matches 1.. run function sacks:ui/row {i:860}
execute if score @s sack.mossy_cobblestone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_cobblestone_slab matches 1.. run function sacks:ui/row {i:861}
execute if score @s sack.mossy_cobblestone_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_cobblestone_stairs matches 1.. run function sacks:ui/row {i:862}
execute if score @s sack.mossy_cobblestone_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mossy_cobblestone_wall matches 1.. run function sacks:ui/row {i:863}
execute if score @s sack.mossy_cobblestone_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_chestplate matches 1.. run function sacks:ui/row {i:925}
execute if score @s sack.netherite_chestplate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_chest_boat matches 1.. run function sacks:ui/row {i:301}
execute if score @s sack.oak_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_candle matches 1.. run function sacks:ui/row {i:263}
execute if score @s sack.orange_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_carpet matches 1.. run function sacks:ui/row {i:279}
execute if score @s sack.orange_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_concrete matches 1.. run function sacks:ui/row {i:362}
execute if score @s sack.orange_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_concrete_powder matches 1.. run function sacks:ui/row {i:378}
execute if score @s sack.orange_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_concrete_slab matches 1.. run function sacks:ui/row {i:394}
execute if score @s sack.orange_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_concrete_stairs matches 1.. run function sacks:ui/row {i:410}
execute if score @s sack.orange_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_cushion matches 1.. run function sacks:ui/row {i:472}
execute if score @s sack.orange_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_chiseled_copper matches 1.. run function sacks:ui/row {i:949}
execute if score @s sack.oxidized_chiseled_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper matches 1.. run function sacks:ui/row {i:950}
execute if score @s sack.oxidized_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_bars matches 1.. run function sacks:ui/row {i:951}
execute if score @s sack.oxidized_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_bulb matches 1.. run function sacks:ui/row {i:952}
execute if score @s sack.oxidized_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_chain matches 1.. run function sacks:ui/row {i:953}
execute if score @s sack.oxidized_copper_chain matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_chest matches 1.. run function sacks:ui/row {i:954}
execute if score @s sack.oxidized_copper_chest matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_door matches 1.. run function sacks:ui/row {i:955}
execute if score @s sack.oxidized_copper_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_golem_statue matches 1.. run function sacks:ui/row {i:956}
execute if score @s sack.oxidized_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_grate matches 1.. run function sacks:ui/row {i:957}
execute if score @s sack.oxidized_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_lantern matches 1.. run function sacks:ui/row {i:958}
execute if score @s sack.oxidized_copper_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_trapdoor matches 1.. run function sacks:ui/row {i:959}
execute if score @s sack.oxidized_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_cut_copper matches 1.. run function sacks:ui/row {i:960}
execute if score @s sack.oxidized_cut_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_cut_copper_slab matches 1.. run function sacks:ui/row {i:961}
execute if score @s sack.oxidized_cut_copper_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_cut_copper_stairs matches 1.. run function sacks:ui/row {i:962}
execute if score @s sack.oxidized_cut_copper_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_moss_carpet matches 1.. run function sacks:ui/row {i:973}
execute if score @s sack.pale_moss_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_chest_boat matches 1.. run function sacks:ui/row {i:302}
execute if score @s sack.pale_oak_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_candle matches 1.. run function sacks:ui/row {i:264}
execute if score @s sack.pink_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_carpet matches 1.. run function sacks:ui/row {i:280}
execute if score @s sack.pink_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_concrete matches 1.. run function sacks:ui/row {i:363}
execute if score @s sack.pink_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_concrete_powder matches 1.. run function sacks:ui/row {i:379}
execute if score @s sack.pink_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_concrete_slab matches 1.. run function sacks:ui/row {i:395}
execute if score @s sack.pink_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_concrete_stairs matches 1.. run function sacks:ui/row {i:411}
execute if score @s sack.pink_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_cushion matches 1.. run function sacks:ui/row {i:473}
execute if score @s sack.pink_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_calcite matches 1.. run function sacks:ui/row {i:1014}
execute if score @s sack.polished_calcite matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_calcite_brick_slab matches 1.. run function sacks:ui/row {i:1015}
execute if score @s sack.polished_calcite_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_calcite_brick_stairs matches 1.. run function sacks:ui/row {i:1016}
execute if score @s sack.polished_calcite_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_calcite_brick_wall matches 1.. run function sacks:ui/row {i:1017}
execute if score @s sack.polished_calcite_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_calcite_bricks matches 1.. run function sacks:ui/row {i:1018}
execute if score @s sack.polished_calcite_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_calcite_slab matches 1.. run function sacks:ui/row {i:1019}
execute if score @s sack.polished_calcite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_calcite_stairs matches 1.. run function sacks:ui/row {i:1020}
execute if score @s sack.polished_calcite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_calcite_wall matches 1.. run function sacks:ui/row {i:1021}
execute if score @s sack.polished_calcite_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_cinnabar matches 1.. run function sacks:ui/row {i:1022}
execute if score @s sack.polished_cinnabar matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_cinnabar_slab matches 1.. run function sacks:ui/row {i:1023}
execute if score @s sack.polished_cinnabar_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_cinnabar_stairs matches 1.. run function sacks:ui/row {i:1024}
execute if score @s sack.polished_cinnabar_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_cinnabar_wall matches 1.. run function sacks:ui/row {i:1025}
execute if score @s sack.polished_cinnabar_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_chest_boat matches 1.. run function sacks:ui/row {i:1046}
execute if score @s sack.poplar_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.popped_chorus_fruit matches 1.. run function sacks:ui/row {i:1066}
execute if score @s sack.popped_chorus_fruit matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_crystals matches 1.. run function sacks:ui/row {i:1089}
execute if score @s sack.prismarine_crystals matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_candle matches 1.. run function sacks:ui/row {i:265}
execute if score @s sack.purple_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_carpet matches 1.. run function sacks:ui/row {i:281}
execute if score @s sack.purple_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_concrete matches 1.. run function sacks:ui/row {i:364}
execute if score @s sack.purple_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_concrete_powder matches 1.. run function sacks:ui/row {i:380}
execute if score @s sack.purple_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_concrete_slab matches 1.. run function sacks:ui/row {i:396}
execute if score @s sack.purple_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_concrete_stairs matches 1.. run function sacks:ui/row {i:412}
execute if score @s sack.purple_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_cushion matches 1.. run function sacks:ui/row {i:474}
execute if score @s sack.purple_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chicken matches 1.. run function sacks:ui/row {i:306}
execute if score @s sack.chicken matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cod matches 1.. run function sacks:ui/row {i:347}
execute if score @s sack.cod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raw_copper matches 1.. run function sacks:ui/row {i:18}
execute if score @s sack.raw_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.recovery_compass matches 1.. run function sacks:ui/row {i:1118}
execute if score @s sack.recovery_compass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_candle matches 1.. run function sacks:ui/row {i:266}
execute if score @s sack.red_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_carpet matches 1.. run function sacks:ui/row {i:282}
execute if score @s sack.red_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_concrete matches 1.. run function sacks:ui/row {i:365}
execute if score @s sack.red_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_concrete_powder matches 1.. run function sacks:ui/row {i:381}
execute if score @s sack.red_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_concrete_slab matches 1.. run function sacks:ui/row {i:397}
execute if score @s sack.red_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_concrete_stairs matches 1.. run function sacks:ui/row {i:413}
execute if score @s sack.red_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_cushion matches 1.. run function sacks:ui/row {i:475}
execute if score @s sack.red_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.comparator matches 1.. run function sacks:ui/row {i:349}
execute if score @s sack.comparator matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.repeating_command_block matches 1.. run function sacks:ui/row {i:1124}
execute if score @s sack.repeating_command_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.resin_clump matches 1.. run function sacks:ui/row {i:1131}
execute if score @s sack.resin_clump matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sculk_catalyst matches 1.. run function sacks:ui/row {i:1151}
execute if score @s sack.sculk_catalyst matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.soul_campfire matches 1.. run function sacks:ui/row {i:1236}
execute if score @s sack.soul_campfire matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_chest_boat matches 1.. run function sacks:ui/row {i:303}
execute if score @s sack.spruce_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_cherry_log matches 1.. run function sacks:ui/row {i:838}
execute if score @s sack.stripped_cherry_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_cherry_wood matches 1.. run function sacks:ui/row {i:1492}
execute if score @s sack.stripped_cherry_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_crimson_hyphae matches 1.. run function sacks:ui/row {i:768}
execute if score @s sack.stripped_crimson_hyphae matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_crimson_stem matches 1.. run function sacks:ui/row {i:1289}
execute if score @s sack.stripped_crimson_stem matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sugar_cane matches 1.. run function sacks:ui/row {i:72}
execute if score @s sack.sugar_cane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.trapped_chest matches 1.. run function sacks:ui/row {i:1366}
execute if score @s sack.trapped_chest matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tube_coral matches 1.. run function sacks:ui/row {i:1372}
execute if score @s sack.tube_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tube_coral_block matches 1.. run function sacks:ui/row {i:1373}
execute if score @s sack.tube_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tube_coral_fan matches 1.. run function sacks:ui/row {i:1374}
execute if score @s sack.tube_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.wind_charge matches 1.. run function sacks:ui/row {i:1477}
execute if score @s sack.wind_charge matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_candle matches 1.. run function sacks:ui/row {i:268}
execute if score @s sack.yellow_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_carpet matches 1.. run function sacks:ui/row {i:284}
execute if score @s sack.yellow_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_concrete matches 1.. run function sacks:ui/row {i:367}
execute if score @s sack.yellow_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_concrete_powder matches 1.. run function sacks:ui/row {i:383}
execute if score @s sack.yellow_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_concrete_slab matches 1.. run function sacks:ui/row {i:399}
execute if score @s sack.yellow_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_concrete_stairs matches 1.. run function sacks:ui/row {i:415}
execute if score @s sack.yellow_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_cushion matches 1.. run function sacks:ui/row {i:477}
execute if score @s sack.yellow_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with C.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
