# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: O","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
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
execute if score @s sack.blue_orchid matches 1.. run function sacks:ui/row {i:947}
execute if score @s sack.blue_orchid matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.experience_bottle matches 1.. run function sacks:ui/row {i:600}
execute if score @s sack.experience_bottle matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.carrot_on_a_stick matches 1.. run function sacks:ui/row {i:285}
execute if score @s sack.carrot_on_a_stick matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.coal_ore matches 1.. run function sacks:ui/row {i:338}
execute if score @s sack.coal_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_ore matches 1.. run function sacks:ui/row {i:443}
execute if score @s sack.copper_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crying_obsidian matches 1.. run function sacks:ui/row {i:106}
execute if score @s sack.crying_obsidian matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_boat matches 1.. run function sacks:ui/row {i:179}
execute if score @s sack.dark_oak_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_chest_boat matches 1.. run function sacks:ui/row {i:298}
execute if score @s sack.dark_oak_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_button matches 1.. run function sacks:ui/row {i:237}
execute if score @s sack.dark_oak_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_door matches 1.. run function sacks:ui/row {i:552}
execute if score @s sack.dark_oak_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_fence matches 1.. run function sacks:ui/row {i:623}
execute if score @s sack.dark_oak_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_fence_gate matches 1.. run function sacks:ui/row {i:635}
execute if score @s sack.dark_oak_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_hanging_sign matches 1.. run function sacks:ui/row {i:727}
execute if score @s sack.dark_oak_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_leaves matches 1.. run function sacks:ui/row {i:821}
execute if score @s sack.dark_oak_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_log matches 1.. run function sacks:ui/row {i:49}
execute if score @s sack.dark_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_planks matches 1.. run function sacks:ui/row {i:989}
execute if score @s sack.dark_oak_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_pressure_plate matches 1.. run function sacks:ui/row {i:1078}
execute if score @s sack.dark_oak_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.dark_oak_trapdoor matches 1.. run function sacks:ui/row {i:1359}
execute if score @s sack.dark_oak_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_wood matches 1.. run function sacks:ui/row {i:1484}
execute if score @s sack.dark_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_coal_ore matches 1.. run function sacks:ui/row {i:513}
execute if score @s sack.deepslate_coal_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_copper_ore matches 1.. run function sacks:ui/row {i:514}
execute if score @s sack.deepslate_copper_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_diamond_ore matches 1.. run function sacks:ui/row {i:515}
execute if score @s sack.deepslate_diamond_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_emerald_ore matches 1.. run function sacks:ui/row {i:516}
execute if score @s sack.deepslate_emerald_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_gold_ore matches 1.. run function sacks:ui/row {i:517}
execute if score @s sack.deepslate_gold_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_iron_ore matches 1.. run function sacks:ui/row {i:518}
execute if score @s sack.deepslate_iron_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_lapis_ore matches 1.. run function sacks:ui/row {i:519}
execute if score @s sack.deepslate_lapis_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_redstone_ore matches 1.. run function sacks:ui/row {i:520}
execute if score @s sack.deepslate_redstone_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_ore matches 1.. run function sacks:ui/row {i:537}
execute if score @s sack.diamond_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.emerald_ore matches 1.. run function sacks:ui/row {i:588}
execute if score @s sack.emerald_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ender_eye matches 1.. run function sacks:ui/row {i:599}
execute if score @s sack.ender_eye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gold_ore matches 1.. run function sacks:ui/row {i:698}
execute if score @s sack.gold_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.heart_of_the_sea matches 1.. run function sacks:ui/row {i:751}
execute if score @s sack.heart_of_the_sea matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_ore matches 1.. run function sacks:ui/row {i:795}
execute if score @s sack.iron_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jack_o_lantern matches 1.. run function sacks:ui/row {i:802}
execute if score @s sack.jack_o_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lapis_ore matches 1.. run function sacks:ui/row {i:807}
execute if score @s sack.lapis_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lily_of_the_valley matches 1.. run function sacks:ui/row {i:832}
execute if score @s sack.lily_of_the_valley matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_gold_ore matches 1.. run function sacks:ui/row {i:917}
execute if score @s sack.nether_gold_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_quartz_ore matches 1.. run function sacks:ui/row {i:918}
execute if score @s sack.nether_quartz_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_boat matches 1.. run function sacks:ui/row {i:182}
execute if score @s sack.oak_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_chest_boat matches 1.. run function sacks:ui/row {i:301}
execute if score @s sack.oak_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_button matches 1.. run function sacks:ui/row {i:240}
execute if score @s sack.oak_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_door matches 1.. run function sacks:ui/row {i:555}
execute if score @s sack.oak_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_fence matches 1.. run function sacks:ui/row {i:626}
execute if score @s sack.oak_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_fence_gate matches 1.. run function sacks:ui/row {i:638}
execute if score @s sack.oak_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_hanging_sign matches 1.. run function sacks:ui/row {i:730}
execute if score @s sack.oak_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_leaves matches 1.. run function sacks:ui/row {i:824}
execute if score @s sack.oak_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_log matches 1.. run function sacks:ui/row {i:44}
execute if score @s sack.oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_planks matches 1.. run function sacks:ui/row {i:992}
execute if score @s sack.oak_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_pressure_plate matches 1.. run function sacks:ui/row {i:1081}
execute if score @s sack.oak_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.oak_trapdoor matches 1.. run function sacks:ui/row {i:1362}
execute if score @s sack.oak_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_wood matches 1.. run function sacks:ui/row {i:1487}
execute if score @s sack.oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.observer matches 1.. run function sacks:ui/row {i:941}
execute if score @s sack.observer matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.obsidian matches 1.. run function sacks:ui/row {i:13}
execute if score @s sack.obsidian matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ocean_monument_map matches 1.. run function sacks:ui/row {i:942}
execute if score @s sack.ocean_monument_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ochre_froglight matches 1.. run function sacks:ui/row {i:943}
execute if score @s sack.ochre_froglight matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ominous_bottle matches 1.. run function sacks:ui/row {i:944}
execute if score @s sack.ominous_bottle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ominous_trial_key matches 1.. run function sacks:ui/row {i:945}
execute if score @s sack.ominous_trial_key matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.open_eyeblossom matches 1.. run function sacks:ui/row {i:946}
execute if score @s sack.open_eyeblossom matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_banner matches 1.. run function sacks:ui/row {i:139}
execute if score @s sack.orange_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_bed matches 1.. run function sacks:ui/row {i:157}
execute if score @s sack.orange_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_bundle matches 1.. run function sacks:ui/row {i:220}
execute if score @s sack.orange_bundle matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.orange_dye matches 1.. run function sacks:ui/row {i:577}
execute if score @s sack.orange_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_glazed_terracotta matches 1.. run function sacks:ui/row {i:683}
execute if score @s sack.orange_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_harness matches 1.. run function sacks:ui/row {i:744}
execute if score @s sack.orange_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_poplar_leaves matches 1.. run function sacks:ui/row {i:1051}
execute if score @s sack.orange_poplar_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_stained_glass matches 1.. run function sacks:ui/row {i:1255}
execute if score @s sack.orange_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_stained_glass_pane matches 1.. run function sacks:ui/row {i:1271}
execute if score @s sack.orange_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_terracotta matches 1.. run function sacks:ui/row {i:1339}
execute if score @s sack.orange_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_tulip matches 1.. run function sacks:ui/row {i:1382}
execute if score @s sack.orange_tulip matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_wool matches 1.. run function sacks:ui/row {i:1516}
execute if score @s sack.orange_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_wool_slab matches 1.. run function sacks:ui/row {i:1532}
execute if score @s sack.orange_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_wool_stairs matches 1.. run function sacks:ui/row {i:1548}
execute if score @s sack.orange_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxeye_daisy matches 1.. run function sacks:ui/row {i:948}
execute if score @s sack.oxeye_daisy matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.oxidized_lightning_rod matches 1.. run function sacks:ui/row {i:963}
execute if score @s sack.oxidized_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_boat matches 1.. run function sacks:ui/row {i:183}
execute if score @s sack.pale_oak_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_chest_boat matches 1.. run function sacks:ui/row {i:302}
execute if score @s sack.pale_oak_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_button matches 1.. run function sacks:ui/row {i:241}
execute if score @s sack.pale_oak_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_door matches 1.. run function sacks:ui/row {i:556}
execute if score @s sack.pale_oak_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_fence matches 1.. run function sacks:ui/row {i:627}
execute if score @s sack.pale_oak_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_fence_gate matches 1.. run function sacks:ui/row {i:639}
execute if score @s sack.pale_oak_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_hanging_sign matches 1.. run function sacks:ui/row {i:731}
execute if score @s sack.pale_oak_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_leaves matches 1.. run function sacks:ui/row {i:825}
execute if score @s sack.pale_oak_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_log matches 1.. run function sacks:ui/row {i:52}
execute if score @s sack.pale_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_planks matches 1.. run function sacks:ui/row {i:993}
execute if score @s sack.pale_oak_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_pressure_plate matches 1.. run function sacks:ui/row {i:1082}
execute if score @s sack.pale_oak_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.pale_oak_trapdoor matches 1.. run function sacks:ui/row {i:1363}
execute if score @s sack.pale_oak_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_wood matches 1.. run function sacks:ui/row {i:1488}
execute if score @s sack.pale_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.redstone_ore matches 1.. run function sacks:ui/row {i:1121}
execute if score @s sack.redstone_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_dark_oak_log matches 1.. run function sacks:ui/row {i:839}
execute if score @s sack.stripped_dark_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_dark_oak_wood matches 1.. run function sacks:ui/row {i:1493}
execute if score @s sack.stripped_dark_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_oak_log matches 1.. run function sacks:ui/row {i:842}
execute if score @s sack.stripped_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_oak_wood matches 1.. run function sacks:ui/row {i:1496}
execute if score @s sack.stripped_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_pale_oak_log matches 1.. run function sacks:ui/row {i:843}
execute if score @s sack.stripped_pale_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_pale_oak_wood matches 1.. run function sacks:ui/row {i:1497}
execute if score @s sack.stripped_pale_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.totem_of_undying matches 1.. run function sacks:ui/row {i:1353}
execute if score @s sack.totem_of_undying matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warm_ocean_ruins_map matches 1.. run function sacks:ui/row {i:1394}
execute if score @s sack.warm_ocean_ruins_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_fungus_on_a_stick matches 1.. run function sacks:ui/row {i:666}
execute if score @s sack.warped_fungus_on_a_stick matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_block matches 1.. run function sacks:ui/row {i:1399}
execute if score @s sack.waxed_copper_block matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with O.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
