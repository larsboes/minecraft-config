# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: L","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.acacia_leaves matches 1.. run function sacks:ui/row {i:818}
execute if score @s sack.acacia_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_log matches 1.. run function sacks:ui/row {i:48}
execute if score @s sack.acacia_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.azalea_leaves matches 1.. run function sacks:ui/row {i:126}
execute if score @s sack.azalea_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_leaves matches 1.. run function sacks:ui/row {i:819}
execute if score @s sack.birch_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_log matches 1.. run function sacks:ui/row {i:46}
execute if score @s sack.birch_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lapis_block matches 1.. run function sacks:ui/row {i:806}
execute if score @s sack.lapis_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chainmail_leggings matches 1.. run function sacks:ui/row {i:293}
execute if score @s sack.chainmail_leggings matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_leaves matches 1.. run function sacks:ui/row {i:820}
execute if score @s sack.cherry_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_log matches 1.. run function sacks:ui/row {i:51}
execute if score @s sack.cherry_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_lantern matches 1.. run function sacks:ui/row {i:439}
execute if score @s sack.copper_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_leggings matches 1.. run function sacks:ui/row {i:440}
execute if score @s sack.copper_leggings matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_leaves matches 1.. run function sacks:ui/row {i:821}
execute if score @s sack.dark_oak_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_log matches 1.. run function sacks:ui/row {i:49}
execute if score @s sack.dark_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_lapis_ore matches 1.. run function sacks:ui/row {i:519}
execute if score @s sack.deepslate_lapis_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_leggings matches 1.. run function sacks:ui/row {i:535}
execute if score @s sack.diamond_leggings matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_lantern matches 1.. run function sacks:ui/row {i:611}
execute if score @s sack.exposed_copper_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_lightning_rod matches 1.. run function sacks:ui/row {i:616}
execute if score @s sack.exposed_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flowering_azalea_leaves matches 1.. run function sacks:ui/row {i:662}
execute if score @s sack.flowering_azalea_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glow_lichen matches 1.. run function sacks:ui/row {i:694}
execute if score @s sack.glow_lichen matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_leggings matches 1.. run function sacks:ui/row {i:708}
execute if score @s sack.golden_leggings matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_leggings matches 1.. run function sacks:ui/row {i:793}
execute if score @s sack.iron_leggings matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jack_o_lantern matches 1.. run function sacks:ui/row {i:802}
execute if score @s sack.jack_o_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_leaves matches 1.. run function sacks:ui/row {i:822}
execute if score @s sack.jungle_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_log matches 1.. run function sacks:ui/row {i:47}
execute if score @s sack.jungle_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ladder matches 1.. run function sacks:ui/row {i:804}
execute if score @s sack.ladder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lantern matches 1.. run function sacks:ui/row {i:805}
execute if score @s sack.lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lapis_lazuli matches 1.. run function sacks:ui/row {i:20}
execute if score @s sack.lapis_lazuli matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lapis_ore matches 1.. run function sacks:ui/row {i:807}
execute if score @s sack.lapis_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.large_amethyst_bud matches 1.. run function sacks:ui/row {i:808}
execute if score @s sack.large_amethyst_bud matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.large_fern matches 1.. run function sacks:ui/row {i:809}
execute if score @s sack.large_fern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lava_bucket matches 1.. run function sacks:ui/row {i:810}
execute if score @s sack.lava_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lead matches 1.. run function sacks:ui/row {i:811}
execute if score @s sack.lead matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.leaf_litter matches 1.. run function sacks:ui/row {i:812}
execute if score @s sack.leaf_litter matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.leather matches 1.. run function sacks:ui/row {i:89}
execute if score @s sack.leather matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.leather_boots matches 1.. run function sacks:ui/row {i:813}
execute if score @s sack.leather_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.leather_helmet matches 1.. run function sacks:ui/row {i:815}
execute if score @s sack.leather_helmet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.leather_horse_armor matches 1.. run function sacks:ui/row {i:816}
execute if score @s sack.leather_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.leather_leggings matches 1.. run function sacks:ui/row {i:817}
execute if score @s sack.leather_leggings matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.leather_chestplate matches 1.. run function sacks:ui/row {i:814}
execute if score @s sack.leather_chestplate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lectern matches 1.. run function sacks:ui/row {i:827}
execute if score @s sack.lectern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lever matches 1.. run function sacks:ui/row {i:828}
execute if score @s sack.lever matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.light_gray_dye matches 1.. run function sacks:ui/row {i:574}
execute if score @s sack.light_gray_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_glazed_terracotta matches 1.. run function sacks:ui/row {i:680}
execute if score @s sack.light_gray_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_harness matches 1.. run function sacks:ui/row {i:741}
execute if score @s sack.light_gray_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_stained_glass matches 1.. run function sacks:ui/row {i:1252}
execute if score @s sack.light_gray_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_stained_glass_pane matches 1.. run function sacks:ui/row {i:1268}
execute if score @s sack.light_gray_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_terracotta matches 1.. run function sacks:ui/row {i:1336}
execute if score @s sack.light_gray_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_wool matches 1.. run function sacks:ui/row {i:1513}
execute if score @s sack.light_gray_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_wool_slab matches 1.. run function sacks:ui/row {i:1529}
execute if score @s sack.light_gray_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_wool_stairs matches 1.. run function sacks:ui/row {i:1545}
execute if score @s sack.light_gray_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_weighted_pressure_plate matches 1.. run function sacks:ui/row {i:829}
execute if score @s sack.light_weighted_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lightning_rod matches 1.. run function sacks:ui/row {i:830}
execute if score @s sack.lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lilac matches 1.. run function sacks:ui/row {i:831}
execute if score @s sack.lilac matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lily_of_the_valley matches 1.. run function sacks:ui/row {i:832}
execute if score @s sack.lily_of_the_valley matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lily_pad matches 1.. run function sacks:ui/row {i:833}
execute if score @s sack.lily_pad matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_banner matches 1.. run function sacks:ui/row {i:137}
execute if score @s sack.lime_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_bed matches 1.. run function sacks:ui/row {i:155}
execute if score @s sack.lime_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_bundle matches 1.. run function sacks:ui/row {i:218}
execute if score @s sack.lime_bundle matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.lime_dye matches 1.. run function sacks:ui/row {i:575}
execute if score @s sack.lime_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_glazed_terracotta matches 1.. run function sacks:ui/row {i:681}
execute if score @s sack.lime_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_harness matches 1.. run function sacks:ui/row {i:742}
execute if score @s sack.lime_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_stained_glass matches 1.. run function sacks:ui/row {i:1253}
execute if score @s sack.lime_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_stained_glass_pane matches 1.. run function sacks:ui/row {i:1269}
execute if score @s sack.lime_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_terracotta matches 1.. run function sacks:ui/row {i:1337}
execute if score @s sack.lime_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_wool matches 1.. run function sacks:ui/row {i:1514}
execute if score @s sack.lime_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_wool_slab matches 1.. run function sacks:ui/row {i:1530}
execute if score @s sack.lime_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_wool_stairs matches 1.. run function sacks:ui/row {i:1546}
execute if score @s sack.lime_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lingering_potion matches 1.. run function sacks:ui/row {i:834}
execute if score @s sack.lingering_potion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lodestone matches 1.. run function sacks:ui/row {i:835}
execute if score @s sack.lodestone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.loom matches 1.. run function sacks:ui/row {i:845}
execute if score @s sack.loom matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_leaves matches 1.. run function sacks:ui/row {i:823}
execute if score @s sack.mangrove_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_log matches 1.. run function sacks:ui/row {i:50}
execute if score @s sack.mangrove_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_leggings matches 1.. run function sacks:ui/row {i:930}
execute if score @s sack.netherite_leggings matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_leaves matches 1.. run function sacks:ui/row {i:824}
execute if score @s sack.oak_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_log matches 1.. run function sacks:ui/row {i:44}
execute if score @s sack.oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_poplar_leaves matches 1.. run function sacks:ui/row {i:1051}
execute if score @s sack.orange_poplar_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_lantern matches 1.. run function sacks:ui/row {i:958}
execute if score @s sack.oxidized_copper_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_lightning_rod matches 1.. run function sacks:ui/row {i:963}
execute if score @s sack.oxidized_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_leaves matches 1.. run function sacks:ui/row {i:825}
execute if score @s sack.pale_oak_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_log matches 1.. run function sacks:ui/row {i:52}
execute if score @s sack.pale_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_log matches 1.. run function sacks:ui/row {i:1054}
execute if score @s sack.poplar_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_poplar_leaves matches 1.. run function sacks:ui/row {i:1052}
execute if score @s sack.red_poplar_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.redstone_lamp matches 1.. run function sacks:ui/row {i:1120}
execute if score @s sack.redstone_lamp matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sea_lantern matches 1.. run function sacks:ui/row {i:1155}
execute if score @s sack.sea_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.soul_lantern matches 1.. run function sacks:ui/row {i:1237}
execute if score @s sack.soul_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_leaves matches 1.. run function sacks:ui/row {i:826}
execute if score @s sack.spruce_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_log matches 1.. run function sacks:ui/row {i:45}
execute if score @s sack.spruce_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_acacia_log matches 1.. run function sacks:ui/row {i:836}
execute if score @s sack.stripped_acacia_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_birch_log matches 1.. run function sacks:ui/row {i:837}
execute if score @s sack.stripped_birch_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_cherry_log matches 1.. run function sacks:ui/row {i:838}
execute if score @s sack.stripped_cherry_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_dark_oak_log matches 1.. run function sacks:ui/row {i:839}
execute if score @s sack.stripped_dark_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_jungle_log matches 1.. run function sacks:ui/row {i:840}
execute if score @s sack.stripped_jungle_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_mangrove_log matches 1.. run function sacks:ui/row {i:841}
execute if score @s sack.stripped_mangrove_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_oak_log matches 1.. run function sacks:ui/row {i:842}
execute if score @s sack.stripped_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_pale_oak_log matches 1.. run function sacks:ui/row {i:843}
execute if score @s sack.stripped_pale_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_poplar_log matches 1.. run function sacks:ui/row {i:1055}
execute if score @s sack.stripped_poplar_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_spruce_log matches 1.. run function sacks:ui/row {i:844}
execute if score @s sack.stripped_spruce_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_lantern matches 1.. run function sacks:ui/row {i:1406}
execute if score @s sack.waxed_copper_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_lantern matches 1.. run function sacks:ui/row {i:1420}
execute if score @s sack.waxed_exposed_copper_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_lightning_rod matches 1.. run function sacks:ui/row {i:1425}
execute if score @s sack.waxed_exposed_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_lightning_rod matches 1.. run function sacks:ui/row {i:1426}
execute if score @s sack.waxed_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_lantern matches 1.. run function sacks:ui/row {i:1436}
execute if score @s sack.waxed_oxidized_copper_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_lightning_rod matches 1.. run function sacks:ui/row {i:1441}
execute if score @s sack.waxed_oxidized_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_lantern matches 1.. run function sacks:ui/row {i:1451}
execute if score @s sack.waxed_weathered_copper_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_lightning_rod matches 1.. run function sacks:ui/row {i:1456}
execute if score @s sack.waxed_weathered_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_lantern matches 1.. run function sacks:ui/row {i:1467}
execute if score @s sack.weathered_copper_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_lightning_rod matches 1.. run function sacks:ui/row {i:1472}
execute if score @s sack.weathered_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_poplar_leaves matches 1.. run function sacks:ui/row {i:1053}
execute if score @s sack.yellow_poplar_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with L.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
