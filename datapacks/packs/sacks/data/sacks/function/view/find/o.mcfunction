# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: O","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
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
execute if score @s sack.blue_orchid matches 1.. run function sacks:ui/row {i:936}
execute if score @s sack.blue_orchid matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.experience_bottle matches 1.. run function sacks:ui/row {i:593}
execute if score @s sack.experience_bottle matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.carrot_on_a_stick matches 1.. run function sacks:ui/row {i:280}
execute if score @s sack.carrot_on_a_stick matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.coal_ore matches 1.. run function sacks:ui/row {i:331}
execute if score @s sack.coal_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_ore matches 1.. run function sacks:ui/row {i:436}
execute if score @s sack.copper_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crying_obsidian matches 1.. run function sacks:ui/row {i:106}
execute if score @s sack.crying_obsidian matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_boat matches 1.. run function sacks:ui/row {i:179}
execute if score @s sack.dark_oak_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_chest_boat matches 1.. run function sacks:ui/row {i:293}
execute if score @s sack.dark_oak_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_button matches 1.. run function sacks:ui/row {i:236}
execute if score @s sack.dark_oak_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_door matches 1.. run function sacks:ui/row {i:545}
execute if score @s sack.dark_oak_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_fence matches 1.. run function sacks:ui/row {i:616}
execute if score @s sack.dark_oak_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_fence_gate matches 1.. run function sacks:ui/row {i:628}
execute if score @s sack.dark_oak_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_hanging_sign matches 1.. run function sacks:ui/row {i:720}
execute if score @s sack.dark_oak_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_leaves matches 1.. run function sacks:ui/row {i:811}
execute if score @s sack.dark_oak_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_log matches 1.. run function sacks:ui/row {i:49}
execute if score @s sack.dark_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_planks matches 1.. run function sacks:ui/row {i:974}
execute if score @s sack.dark_oak_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_pressure_plate matches 1.. run function sacks:ui/row {i:1055}
execute if score @s sack.dark_oak_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_sapling matches 1.. run function sacks:ui/row {i:61}
execute if score @s sack.dark_oak_sapling matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_shelf matches 1.. run function sacks:ui/row {i:1144}
execute if score @s sack.dark_oak_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_sign matches 1.. run function sacks:ui/row {i:1164}
execute if score @s sack.dark_oak_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_slab matches 1.. run function sacks:ui/row {i:1180}
execute if score @s sack.dark_oak_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_stairs matches 1.. run function sacks:ui/row {i:1255}
execute if score @s sack.dark_oak_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_trapdoor matches 1.. run function sacks:ui/row {i:1332}
execute if score @s sack.dark_oak_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_wood matches 1.. run function sacks:ui/row {i:1457}
execute if score @s sack.dark_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_coal_ore matches 1.. run function sacks:ui/row {i:506}
execute if score @s sack.deepslate_coal_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_copper_ore matches 1.. run function sacks:ui/row {i:507}
execute if score @s sack.deepslate_copper_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_diamond_ore matches 1.. run function sacks:ui/row {i:508}
execute if score @s sack.deepslate_diamond_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_emerald_ore matches 1.. run function sacks:ui/row {i:509}
execute if score @s sack.deepslate_emerald_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_gold_ore matches 1.. run function sacks:ui/row {i:510}
execute if score @s sack.deepslate_gold_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_iron_ore matches 1.. run function sacks:ui/row {i:511}
execute if score @s sack.deepslate_iron_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_lapis_ore matches 1.. run function sacks:ui/row {i:512}
execute if score @s sack.deepslate_lapis_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_redstone_ore matches 1.. run function sacks:ui/row {i:513}
execute if score @s sack.deepslate_redstone_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_ore matches 1.. run function sacks:ui/row {i:530}
execute if score @s sack.diamond_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.emerald_ore matches 1.. run function sacks:ui/row {i:581}
execute if score @s sack.emerald_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ender_eye matches 1.. run function sacks:ui/row {i:592}
execute if score @s sack.ender_eye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gold_ore matches 1.. run function sacks:ui/row {i:691}
execute if score @s sack.gold_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.heart_of_the_sea matches 1.. run function sacks:ui/row {i:744}
execute if score @s sack.heart_of_the_sea matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_ore matches 1.. run function sacks:ui/row {i:785}
execute if score @s sack.iron_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jack_o_lantern matches 1.. run function sacks:ui/row {i:792}
execute if score @s sack.jack_o_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lapis_ore matches 1.. run function sacks:ui/row {i:797}
execute if score @s sack.lapis_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lily_of_the_valley matches 1.. run function sacks:ui/row {i:822}
execute if score @s sack.lily_of_the_valley matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_gold_ore matches 1.. run function sacks:ui/row {i:906}
execute if score @s sack.nether_gold_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_quartz_ore matches 1.. run function sacks:ui/row {i:907}
execute if score @s sack.nether_quartz_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_boat matches 1.. run function sacks:ui/row {i:182}
execute if score @s sack.oak_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_chest_boat matches 1.. run function sacks:ui/row {i:296}
execute if score @s sack.oak_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_button matches 1.. run function sacks:ui/row {i:239}
execute if score @s sack.oak_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_door matches 1.. run function sacks:ui/row {i:548}
execute if score @s sack.oak_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_fence matches 1.. run function sacks:ui/row {i:619}
execute if score @s sack.oak_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_fence_gate matches 1.. run function sacks:ui/row {i:631}
execute if score @s sack.oak_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_hanging_sign matches 1.. run function sacks:ui/row {i:723}
execute if score @s sack.oak_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_leaves matches 1.. run function sacks:ui/row {i:814}
execute if score @s sack.oak_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_log matches 1.. run function sacks:ui/row {i:44}
execute if score @s sack.oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_planks matches 1.. run function sacks:ui/row {i:977}
execute if score @s sack.oak_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_pressure_plate matches 1.. run function sacks:ui/row {i:1058}
execute if score @s sack.oak_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_sapling matches 1.. run function sacks:ui/row {i:56}
execute if score @s sack.oak_sapling matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_shelf matches 1.. run function sacks:ui/row {i:1147}
execute if score @s sack.oak_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_sign matches 1.. run function sacks:ui/row {i:1167}
execute if score @s sack.oak_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_slab matches 1.. run function sacks:ui/row {i:1183}
execute if score @s sack.oak_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_stairs matches 1.. run function sacks:ui/row {i:1258}
execute if score @s sack.oak_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_trapdoor matches 1.. run function sacks:ui/row {i:1335}
execute if score @s sack.oak_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_wood matches 1.. run function sacks:ui/row {i:1460}
execute if score @s sack.oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.observer matches 1.. run function sacks:ui/row {i:930}
execute if score @s sack.observer matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.obsidian matches 1.. run function sacks:ui/row {i:13}
execute if score @s sack.obsidian matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ocean_monument_map matches 1.. run function sacks:ui/row {i:931}
execute if score @s sack.ocean_monument_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ochre_froglight matches 1.. run function sacks:ui/row {i:932}
execute if score @s sack.ochre_froglight matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ominous_bottle matches 1.. run function sacks:ui/row {i:933}
execute if score @s sack.ominous_bottle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ominous_trial_key matches 1.. run function sacks:ui/row {i:934}
execute if score @s sack.ominous_trial_key matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.open_eyeblossom matches 1.. run function sacks:ui/row {i:935}
execute if score @s sack.open_eyeblossom matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_banner matches 1.. run function sacks:ui/row {i:139}
execute if score @s sack.orange_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_bed matches 1.. run function sacks:ui/row {i:157}
execute if score @s sack.orange_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_bundle matches 1.. run function sacks:ui/row {i:219}
execute if score @s sack.orange_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_candle matches 1.. run function sacks:ui/row {i:258}
execute if score @s sack.orange_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_carpet matches 1.. run function sacks:ui/row {i:274}
execute if score @s sack.orange_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_concrete matches 1.. run function sacks:ui/row {i:355}
execute if score @s sack.orange_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_concrete_powder matches 1.. run function sacks:ui/row {i:371}
execute if score @s sack.orange_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_concrete_slab matches 1.. run function sacks:ui/row {i:387}
execute if score @s sack.orange_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_concrete_stairs matches 1.. run function sacks:ui/row {i:403}
execute if score @s sack.orange_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_cushion matches 1.. run function sacks:ui/row {i:465}
execute if score @s sack.orange_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_dye matches 1.. run function sacks:ui/row {i:570}
execute if score @s sack.orange_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_glazed_terracotta matches 1.. run function sacks:ui/row {i:676}
execute if score @s sack.orange_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_harness matches 1.. run function sacks:ui/row {i:737}
execute if score @s sack.orange_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_poplar_leaves matches 1.. run function sacks:ui/row {i:1028}
execute if score @s sack.orange_poplar_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_stained_glass matches 1.. run function sacks:ui/row {i:1228}
execute if score @s sack.orange_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_stained_glass_pane matches 1.. run function sacks:ui/row {i:1244}
execute if score @s sack.orange_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_terracotta matches 1.. run function sacks:ui/row {i:1312}
execute if score @s sack.orange_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_tulip matches 1.. run function sacks:ui/row {i:1355}
execute if score @s sack.orange_tulip matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_wool matches 1.. run function sacks:ui/row {i:1489}
execute if score @s sack.orange_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_wool_slab matches 1.. run function sacks:ui/row {i:1505}
execute if score @s sack.orange_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_wool_stairs matches 1.. run function sacks:ui/row {i:1521}
execute if score @s sack.orange_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxeye_daisy matches 1.. run function sacks:ui/row {i:937}
execute if score @s sack.oxeye_daisy matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_chiseled_copper matches 1.. run function sacks:ui/row {i:938}
execute if score @s sack.oxidized_chiseled_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper matches 1.. run function sacks:ui/row {i:939}
execute if score @s sack.oxidized_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_bars matches 1.. run function sacks:ui/row {i:940}
execute if score @s sack.oxidized_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_bulb matches 1.. run function sacks:ui/row {i:941}
execute if score @s sack.oxidized_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_chain matches 1.. run function sacks:ui/row {i:942}
execute if score @s sack.oxidized_copper_chain matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_chest matches 1.. run function sacks:ui/row {i:943}
execute if score @s sack.oxidized_copper_chest matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_door matches 1.. run function sacks:ui/row {i:944}
execute if score @s sack.oxidized_copper_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_golem_statue matches 1.. run function sacks:ui/row {i:945}
execute if score @s sack.oxidized_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_grate matches 1.. run function sacks:ui/row {i:946}
execute if score @s sack.oxidized_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_lantern matches 1.. run function sacks:ui/row {i:947}
execute if score @s sack.oxidized_copper_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_trapdoor matches 1.. run function sacks:ui/row {i:948}
execute if score @s sack.oxidized_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_cut_copper matches 1.. run function sacks:ui/row {i:949}
execute if score @s sack.oxidized_cut_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_cut_copper_slab matches 1.. run function sacks:ui/row {i:950}
execute if score @s sack.oxidized_cut_copper_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_cut_copper_stairs matches 1.. run function sacks:ui/row {i:951}
execute if score @s sack.oxidized_cut_copper_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_lightning_rod matches 1.. run function sacks:ui/row {i:952}
execute if score @s sack.oxidized_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_boat matches 1.. run function sacks:ui/row {i:183}
execute if score @s sack.pale_oak_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_chest_boat matches 1.. run function sacks:ui/row {i:297}
execute if score @s sack.pale_oak_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_button matches 1.. run function sacks:ui/row {i:240}
execute if score @s sack.pale_oak_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_door matches 1.. run function sacks:ui/row {i:549}
execute if score @s sack.pale_oak_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_fence matches 1.. run function sacks:ui/row {i:620}
execute if score @s sack.pale_oak_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_fence_gate matches 1.. run function sacks:ui/row {i:632}
execute if score @s sack.pale_oak_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_hanging_sign matches 1.. run function sacks:ui/row {i:724}
execute if score @s sack.pale_oak_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_leaves matches 1.. run function sacks:ui/row {i:815}
execute if score @s sack.pale_oak_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_log matches 1.. run function sacks:ui/row {i:52}
execute if score @s sack.pale_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_planks matches 1.. run function sacks:ui/row {i:978}
execute if score @s sack.pale_oak_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_pressure_plate matches 1.. run function sacks:ui/row {i:1059}
execute if score @s sack.pale_oak_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_sapling matches 1.. run function sacks:ui/row {i:63}
execute if score @s sack.pale_oak_sapling matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_shelf matches 1.. run function sacks:ui/row {i:1148}
execute if score @s sack.pale_oak_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_sign matches 1.. run function sacks:ui/row {i:1168}
execute if score @s sack.pale_oak_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_slab matches 1.. run function sacks:ui/row {i:1184}
execute if score @s sack.pale_oak_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_stairs matches 1.. run function sacks:ui/row {i:1259}
execute if score @s sack.pale_oak_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_trapdoor matches 1.. run function sacks:ui/row {i:1336}
execute if score @s sack.pale_oak_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_wood matches 1.. run function sacks:ui/row {i:1461}
execute if score @s sack.pale_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.redstone_ore matches 1.. run function sacks:ui/row {i:1098}
execute if score @s sack.redstone_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_dark_oak_log matches 1.. run function sacks:ui/row {i:829}
execute if score @s sack.stripped_dark_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_dark_oak_wood matches 1.. run function sacks:ui/row {i:1466}
execute if score @s sack.stripped_dark_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_oak_log matches 1.. run function sacks:ui/row {i:832}
execute if score @s sack.stripped_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_oak_wood matches 1.. run function sacks:ui/row {i:1469}
execute if score @s sack.stripped_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_pale_oak_log matches 1.. run function sacks:ui/row {i:833}
execute if score @s sack.stripped_pale_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_pale_oak_wood matches 1.. run function sacks:ui/row {i:1470}
execute if score @s sack.stripped_pale_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.totem_of_undying matches 1.. run function sacks:ui/row {i:1326}
execute if score @s sack.totem_of_undying matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warm_ocean_ruins_map matches 1.. run function sacks:ui/row {i:1367}
execute if score @s sack.warm_ocean_ruins_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_fungus_on_a_stick matches 1.. run function sacks:ui/row {i:659}
execute if score @s sack.warped_fungus_on_a_stick matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_block matches 1.. run function sacks:ui/row {i:1372}
execute if score @s sack.waxed_copper_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_chiseled_copper matches 1.. run function sacks:ui/row {i:1400}
execute if score @s sack.waxed_oxidized_chiseled_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper matches 1.. run function sacks:ui/row {i:1401}
execute if score @s sack.waxed_oxidized_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_bars matches 1.. run function sacks:ui/row {i:1402}
execute if score @s sack.waxed_oxidized_copper_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_bulb matches 1.. run function sacks:ui/row {i:1403}
execute if score @s sack.waxed_oxidized_copper_bulb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_chain matches 1.. run function sacks:ui/row {i:1404}
execute if score @s sack.waxed_oxidized_copper_chain matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_chest matches 1.. run function sacks:ui/row {i:1405}
execute if score @s sack.waxed_oxidized_copper_chest matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_door matches 1.. run function sacks:ui/row {i:1406}
execute if score @s sack.waxed_oxidized_copper_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_golem_statue matches 1.. run function sacks:ui/row {i:1407}
execute if score @s sack.waxed_oxidized_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_grate matches 1.. run function sacks:ui/row {i:1408}
execute if score @s sack.waxed_oxidized_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_lantern matches 1.. run function sacks:ui/row {i:1409}
execute if score @s sack.waxed_oxidized_copper_lantern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_trapdoor matches 1.. run function sacks:ui/row {i:1410}
execute if score @s sack.waxed_oxidized_copper_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_cut_copper matches 1.. run function sacks:ui/row {i:1411}
execute if score @s sack.waxed_oxidized_cut_copper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_cut_copper_slab matches 1.. run function sacks:ui/row {i:1412}
execute if score @s sack.waxed_oxidized_cut_copper_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1413}
execute if score @s sack.waxed_oxidized_cut_copper_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_lightning_rod matches 1.. run function sacks:ui/row {i:1414}
execute if score @s sack.waxed_oxidized_lightning_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with O.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
