# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: P","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.acacia_planks matches 1.. run function sacks:ui/row {i:969}
execute if score @s sack.acacia_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_pressure_plate matches 1.. run function sacks:ui/row {i:1050}
execute if score @s sack.acacia_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.angler_pottery_sherd matches 1.. run function sacks:ui/row {i:118}
execute if score @s sack.angler_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.archer_pottery_sherd matches 1.. run function sacks:ui/row {i:120}
execute if score @s sack.archer_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.arms_up_pottery_sherd matches 1.. run function sacks:ui/row {i:123}
execute if score @s sack.arms_up_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.baked_potato matches 1.. run function sacks:ui/row {i:128}
execute if score @s sack.baked_potato matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_planks matches 1.. run function sacks:ui/row {i:970}
execute if score @s sack.bamboo_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_pressure_plate matches 1.. run function sacks:ui/row {i:1051}
execute if score @s sack.bamboo_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.birch_planks matches 1.. run function sacks:ui/row {i:971}
execute if score @s sack.birch_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_pressure_plate matches 1.. run function sacks:ui/row {i:1052}
execute if score @s sack.birch_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_concrete_powder matches 1.. run function sacks:ui/row {i:361}
execute if score @s sack.black_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_stained_glass_pane matches 1.. run function sacks:ui/row {i:1234}
execute if score @s sack.black_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blade_pottery_sherd matches 1.. run function sacks:ui/row {i:172}
execute if score @s sack.blade_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blaze_powder matches 1.. run function sacks:ui/row {i:174}
execute if score @s sack.blaze_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_concrete_powder matches 1.. run function sacks:ui/row {i:362}
execute if score @s sack.blue_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_stained_glass_pane matches 1.. run function sacks:ui/row {i:1235}
execute if score @s sack.blue_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bordure_indented_banner_pattern matches 1.. run function sacks:ui/row {i:189}
execute if score @s sack.bordure_indented_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brewer_pottery_sherd matches 1.. run function sacks:ui/row {i:197}
execute if score @s sack.brewer_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_concrete_powder matches 1.. run function sacks:ui/row {i:363}
execute if score @s sack.brown_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_stained_glass_pane matches 1.. run function sacks:ui/row {i:1236}
execute if score @s sack.brown_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pufferfish_bucket matches 1.. run function sacks:ui/row {i:1073}
execute if score @s sack.pufferfish_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.burn_pottery_sherd matches 1.. run function sacks:ui/row {i:229}
execute if score @s sack.burn_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.carved_pumpkin matches 1.. run function sacks:ui/row {i:282}
execute if score @s sack.carved_pumpkin matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_planks matches 1.. run function sacks:ui/row {i:972}
execute if score @s sack.cherry_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_pressure_plate matches 1.. run function sacks:ui/row {i:1053}
execute if score @s sack.cherry_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_polished_blackstone matches 1.. run function sacks:ui/row {i:308}
execute if score @s sack.chiseled_polished_blackstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chorus_plant matches 1.. run function sacks:ui/row {i:318}
execute if score @s sack.chorus_plant matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cooked_porkchop matches 1.. run function sacks:ui/row {i:414}
execute if score @s sack.cooked_porkchop matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_pickaxe matches 1.. run function sacks:ui/row {i:437}
execute if score @s sack.copper_pickaxe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_polished_blackstone_bricks matches 1.. run function sacks:ui/row {i:447}
execute if score @s sack.cracked_polished_blackstone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_planks matches 1.. run function sacks:ui/row {i:973}
execute if score @s sack.crimson_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_pressure_plate matches 1.. run function sacks:ui/row {i:1054}
execute if score @s sack.crimson_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_concrete_powder matches 1.. run function sacks:ui/row {i:364}
execute if score @s sack.cyan_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_stained_glass_pane matches 1.. run function sacks:ui/row {i:1237}
execute if score @s sack.cyan_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.danger_pottery_sherd matches 1.. run function sacks:ui/row {i:480}
execute if score @s sack.danger_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_planks matches 1.. run function sacks:ui/row {i:974}
execute if score @s sack.dark_oak_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_pressure_plate matches 1.. run function sacks:ui/row {i:1055}
execute if score @s sack.dark_oak_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_prismarine matches 1.. run function sacks:ui/row {i:481}
execute if score @s sack.dark_prismarine matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_prismarine_slab matches 1.. run function sacks:ui/row {i:482}
execute if score @s sack.dark_prismarine_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_prismarine_stairs matches 1.. run function sacks:ui/row {i:483}
execute if score @s sack.dark_prismarine_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.decorated_pot matches 1.. run function sacks:ui/row {i:501}
execute if score @s sack.decorated_pot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.desert_pyramid_map matches 1.. run function sacks:ui/row {i:518}
execute if score @s sack.desert_pyramid_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_pickaxe matches 1.. run function sacks:ui/row {i:531}
execute if score @s sack.diamond_pickaxe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ender_pearl matches 1.. run function sacks:ui/row {i:91}
execute if score @s sack.ender_pearl matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.explorer_pottery_sherd matches 1.. run function sacks:ui/row {i:594}
execute if score @s sack.explorer_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.field_masoned_banner_pattern matches 1.. run function sacks:ui/row {i:637}
execute if score @s sack.field_masoned_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flow_pottery_sherd matches 1.. run function sacks:ui/row {i:651}
execute if score @s sack.flow_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flower_pot matches 1.. run function sacks:ui/row {i:653}
execute if score @s sack.flower_pot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.friend_pottery_sherd matches 1.. run function sacks:ui/row {i:656}
execute if score @s sack.friend_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glass_pane matches 1.. run function sacks:ui/row {i:665}
execute if score @s sack.glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_pickaxe matches 1.. run function sacks:ui/row {i:703}
execute if score @s sack.golden_pickaxe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_concrete_powder matches 1.. run function sacks:ui/row {i:365}
execute if score @s sack.gray_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_stained_glass_pane matches 1.. run function sacks:ui/row {i:1238}
execute if score @s sack.gray_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_concrete_powder matches 1.. run function sacks:ui/row {i:366}
execute if score @s sack.green_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_stained_glass_pane matches 1.. run function sacks:ui/row {i:1239}
execute if score @s sack.green_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.guster_pottery_sherd matches 1.. run function sacks:ui/row {i:713}
execute if score @s sack.guster_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.heart_pottery_sherd matches 1.. run function sacks:ui/row {i:745}
execute if score @s sack.heart_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.heartbreak_pottery_sherd matches 1.. run function sacks:ui/row {i:746}
execute if score @s sack.heartbreak_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.heavy_weighted_pressure_plate matches 1.. run function sacks:ui/row {i:748}
execute if score @s sack.heavy_weighted_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.howl_pottery_sherd matches 1.. run function sacks:ui/row {i:759}
execute if score @s sack.howl_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_pickaxe matches 1.. run function sacks:ui/row {i:786}
execute if score @s sack.iron_pickaxe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_planks matches 1.. run function sacks:ui/row {i:975}
execute if score @s sack.jungle_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_pressure_plate matches 1.. run function sacks:ui/row {i:1056}
execute if score @s sack.jungle_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_pyramid_map matches 1.. run function sacks:ui/row {i:1080}
execute if score @s sack.jungle_pyramid_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.leather_leggings matches 1.. run function sacks:ui/row {i:807}
execute if score @s sack.leather_leggings matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_concrete_powder matches 1.. run function sacks:ui/row {i:367}
execute if score @s sack.light_blue_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_stained_glass_pane matches 1.. run function sacks:ui/row {i:1240}
execute if score @s sack.light_blue_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_concrete_powder matches 1.. run function sacks:ui/row {i:368}
execute if score @s sack.light_gray_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_stained_glass_pane matches 1.. run function sacks:ui/row {i:1241}
execute if score @s sack.light_gray_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_weighted_pressure_plate matches 1.. run function sacks:ui/row {i:819}
execute if score @s sack.light_weighted_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lily_pad matches 1.. run function sacks:ui/row {i:823}
execute if score @s sack.lily_pad matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_concrete_powder matches 1.. run function sacks:ui/row {i:369}
execute if score @s sack.lime_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_stained_glass_pane matches 1.. run function sacks:ui/row {i:1242}
execute if score @s sack.lime_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lingering_potion matches 1.. run function sacks:ui/row {i:824}
execute if score @s sack.lingering_potion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_concrete_powder matches 1.. run function sacks:ui/row {i:370}
execute if score @s sack.magenta_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_stained_glass_pane matches 1.. run function sacks:ui/row {i:1243}
execute if score @s sack.magenta_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_planks matches 1.. run function sacks:ui/row {i:976}
execute if score @s sack.mangrove_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_pressure_plate matches 1.. run function sacks:ui/row {i:1057}
execute if score @s sack.mangrove_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_propagule matches 1.. run function sacks:ui/row {i:64}
execute if score @s sack.mangrove_propagule matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.miner_pottery_sherd matches 1.. run function sacks:ui/row {i:844}
execute if score @s sack.miner_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mourner_pottery_sherd matches 1.. run function sacks:ui/row {i:858}
execute if score @s sack.mourner_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_pickaxe matches 1.. run function sacks:ui/row {i:921}
execute if score @s sack.netherite_pickaxe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_planks matches 1.. run function sacks:ui/row {i:977}
execute if score @s sack.oak_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_pressure_plate matches 1.. run function sacks:ui/row {i:1058}
execute if score @s sack.oak_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_concrete_powder matches 1.. run function sacks:ui/row {i:371}
execute if score @s sack.orange_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_poplar_leaves matches 1.. run function sacks:ui/row {i:1028}
execute if score @s sack.orange_poplar_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_stained_glass_pane matches 1.. run function sacks:ui/row {i:1244}
execute if score @s sack.orange_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.packed_ice matches 1.. run function sacks:ui/row {i:953}
execute if score @s sack.packed_ice matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.packed_mud matches 1.. run function sacks:ui/row {i:954}
execute if score @s sack.packed_mud matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.painting matches 1.. run function sacks:ui/row {i:955}
execute if score @s sack.painting matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_hanging_moss matches 1.. run function sacks:ui/row {i:956}
execute if score @s sack.pale_hanging_moss matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_moss_block matches 1.. run function sacks:ui/row {i:957}
execute if score @s sack.pale_moss_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_moss_carpet matches 1.. run function sacks:ui/row {i:958}
execute if score @s sack.pale_moss_carpet matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.paper matches 1.. run function sacks:ui/row {i:959}
execute if score @s sack.paper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pearlescent_froglight matches 1.. run function sacks:ui/row {i:960}
execute if score @s sack.pearlescent_froglight matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.peony matches 1.. run function sacks:ui/row {i:961}
execute if score @s sack.peony matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.phantom_membrane matches 1.. run function sacks:ui/row {i:93}
execute if score @s sack.phantom_membrane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.piglin_head matches 1.. run function sacks:ui/row {i:964}
execute if score @s sack.piglin_head matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_banner matches 1.. run function sacks:ui/row {i:140}
execute if score @s sack.pink_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_bed matches 1.. run function sacks:ui/row {i:158}
execute if score @s sack.pink_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_bundle matches 1.. run function sacks:ui/row {i:220}
execute if score @s sack.pink_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_candle matches 1.. run function sacks:ui/row {i:259}
execute if score @s sack.pink_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_carpet matches 1.. run function sacks:ui/row {i:275}
execute if score @s sack.pink_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_concrete matches 1.. run function sacks:ui/row {i:356}
execute if score @s sack.pink_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_concrete_powder matches 1.. run function sacks:ui/row {i:372}
execute if score @s sack.pink_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_concrete_slab matches 1.. run function sacks:ui/row {i:388}
execute if score @s sack.pink_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_concrete_stairs matches 1.. run function sacks:ui/row {i:404}
execute if score @s sack.pink_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_cushion matches 1.. run function sacks:ui/row {i:466}
execute if score @s sack.pink_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_dye matches 1.. run function sacks:ui/row {i:571}
execute if score @s sack.pink_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_glazed_terracotta matches 1.. run function sacks:ui/row {i:677}
execute if score @s sack.pink_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_harness matches 1.. run function sacks:ui/row {i:738}
execute if score @s sack.pink_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_petals matches 1.. run function sacks:ui/row {i:962}
execute if score @s sack.pink_petals matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_stained_glass matches 1.. run function sacks:ui/row {i:1229}
execute if score @s sack.pink_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_stained_glass_pane matches 1.. run function sacks:ui/row {i:1245}
execute if score @s sack.pink_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_terracotta matches 1.. run function sacks:ui/row {i:1313}
execute if score @s sack.pink_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_tulip matches 1.. run function sacks:ui/row {i:1356}
execute if score @s sack.pink_tulip matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_wool matches 1.. run function sacks:ui/row {i:1490}
execute if score @s sack.pink_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_wool_slab matches 1.. run function sacks:ui/row {i:1506}
execute if score @s sack.pink_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_wool_stairs matches 1.. run function sacks:ui/row {i:1522}
execute if score @s sack.pink_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.piston matches 1.. run function sacks:ui/row {i:965}
execute if score @s sack.piston matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pitcher_plant matches 1.. run function sacks:ui/row {i:966}
execute if score @s sack.pitcher_plant matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pitcher_pod matches 1.. run function sacks:ui/row {i:967}
execute if score @s sack.pitcher_pod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.plains_village_map matches 1.. run function sacks:ui/row {i:968}
execute if score @s sack.plains_village_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.player_head matches 1.. run function sacks:ui/row {i:981}
execute if score @s sack.player_head matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.plenty_pottery_sherd matches 1.. run function sacks:ui/row {i:982}
execute if score @s sack.plenty_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.podzol matches 1.. run function sacks:ui/row {i:983}
execute if score @s sack.podzol matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pointed_dripstone matches 1.. run function sacks:ui/row {i:984}
execute if score @s sack.pointed_dripstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poisonous_potato matches 1.. run function sacks:ui/row {i:69}
execute if score @s sack.poisonous_potato matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_andesite matches 1.. run function sacks:ui/row {i:985}
execute if score @s sack.polished_andesite matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_andesite_slab matches 1.. run function sacks:ui/row {i:986}
execute if score @s sack.polished_andesite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_andesite_stairs matches 1.. run function sacks:ui/row {i:987}
execute if score @s sack.polished_andesite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.polished_cinnabar matches 1.. run function sacks:ui/row {i:999}
execute if score @s sack.polished_cinnabar matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_cinnabar_slab matches 1.. run function sacks:ui/row {i:1000}
execute if score @s sack.polished_cinnabar_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_cinnabar_stairs matches 1.. run function sacks:ui/row {i:1001}
execute if score @s sack.polished_cinnabar_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_cinnabar_wall matches 1.. run function sacks:ui/row {i:1002}
execute if score @s sack.polished_cinnabar_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_deepslate matches 1.. run function sacks:ui/row {i:1003}
execute if score @s sack.polished_deepslate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_deepslate_slab matches 1.. run function sacks:ui/row {i:1004}
execute if score @s sack.polished_deepslate_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_deepslate_stairs matches 1.. run function sacks:ui/row {i:1005}
execute if score @s sack.polished_deepslate_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_deepslate_wall matches 1.. run function sacks:ui/row {i:1006}
execute if score @s sack.polished_deepslate_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_diorite matches 1.. run function sacks:ui/row {i:1007}
execute if score @s sack.polished_diorite matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_diorite_slab matches 1.. run function sacks:ui/row {i:1008}
execute if score @s sack.polished_diorite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_diorite_stairs matches 1.. run function sacks:ui/row {i:1009}
execute if score @s sack.polished_diorite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_granite matches 1.. run function sacks:ui/row {i:1010}
execute if score @s sack.polished_granite matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_granite_slab matches 1.. run function sacks:ui/row {i:1011}
execute if score @s sack.polished_granite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_granite_stairs matches 1.. run function sacks:ui/row {i:1012}
execute if score @s sack.polished_granite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_sulfur matches 1.. run function sacks:ui/row {i:1013}
execute if score @s sack.polished_sulfur matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_sulfur_slab matches 1.. run function sacks:ui/row {i:1014}
execute if score @s sack.polished_sulfur_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_sulfur_stairs matches 1.. run function sacks:ui/row {i:1015}
execute if score @s sack.polished_sulfur_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_sulfur_wall matches 1.. run function sacks:ui/row {i:1016}
execute if score @s sack.polished_sulfur_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_tuff matches 1.. run function sacks:ui/row {i:1017}
execute if score @s sack.polished_tuff matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_tuff_slab matches 1.. run function sacks:ui/row {i:1018}
execute if score @s sack.polished_tuff_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_tuff_stairs matches 1.. run function sacks:ui/row {i:1019}
execute if score @s sack.polished_tuff_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_tuff_wall matches 1.. run function sacks:ui/row {i:1020}
execute if score @s sack.polished_tuff_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_boat matches 1.. run function sacks:ui/row {i:1021}
execute if score @s sack.poplar_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_chest_boat matches 1.. run function sacks:ui/row {i:1023}
execute if score @s sack.poplar_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_button matches 1.. run function sacks:ui/row {i:1022}
execute if score @s sack.poplar_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_door matches 1.. run function sacks:ui/row {i:1024}
execute if score @s sack.poplar_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_fence matches 1.. run function sacks:ui/row {i:1025}
execute if score @s sack.poplar_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_fence_gate matches 1.. run function sacks:ui/row {i:1026}
execute if score @s sack.poplar_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_hanging_sign matches 1.. run function sacks:ui/row {i:1027}
execute if score @s sack.poplar_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_log matches 1.. run function sacks:ui/row {i:1031}
execute if score @s sack.poplar_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_planks matches 1.. run function sacks:ui/row {i:1033}
execute if score @s sack.poplar_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_pressure_plate matches 1.. run function sacks:ui/row {i:1034}
execute if score @s sack.poplar_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_sapling matches 1.. run function sacks:ui/row {i:1035}
execute if score @s sack.poplar_sapling matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_shelf matches 1.. run function sacks:ui/row {i:1036}
execute if score @s sack.poplar_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_sign matches 1.. run function sacks:ui/row {i:1037}
execute if score @s sack.poplar_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_slab matches 1.. run function sacks:ui/row {i:1038}
execute if score @s sack.poplar_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_stairs matches 1.. run function sacks:ui/row {i:1039}
execute if score @s sack.poplar_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_trapdoor matches 1.. run function sacks:ui/row {i:1040}
execute if score @s sack.poplar_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_wood matches 1.. run function sacks:ui/row {i:1041}
execute if score @s sack.poplar_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.popped_chorus_fruit matches 1.. run function sacks:ui/row {i:1043}
execute if score @s sack.popped_chorus_fruit matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poppy matches 1.. run function sacks:ui/row {i:1044}
execute if score @s sack.poppy matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.potato matches 1.. run function sacks:ui/row {i:68}
execute if score @s sack.potato matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.potent_sulfur matches 1.. run function sacks:ui/row {i:1046}
execute if score @s sack.potent_sulfur matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.potion matches 1.. run function sacks:ui/row {i:1047}
execute if score @s sack.potion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.powder_snow_bucket matches 1.. run function sacks:ui/row {i:1048}
execute if score @s sack.powder_snow_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.powered_rail matches 1.. run function sacks:ui/row {i:1049}
execute if score @s sack.powered_rail matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine matches 1.. run function sacks:ui/row {i:1062}
execute if score @s sack.prismarine matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_brick_slab matches 1.. run function sacks:ui/row {i:1063}
execute if score @s sack.prismarine_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_brick_stairs matches 1.. run function sacks:ui/row {i:1064}
execute if score @s sack.prismarine_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_bricks matches 1.. run function sacks:ui/row {i:1065}
execute if score @s sack.prismarine_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_crystals matches 1.. run function sacks:ui/row {i:1066}
execute if score @s sack.prismarine_crystals matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_shard matches 1.. run function sacks:ui/row {i:1067}
execute if score @s sack.prismarine_shard matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_slab matches 1.. run function sacks:ui/row {i:1068}
execute if score @s sack.prismarine_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_stairs matches 1.. run function sacks:ui/row {i:1069}
execute if score @s sack.prismarine_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prismarine_wall matches 1.. run function sacks:ui/row {i:1070}
execute if score @s sack.prismarine_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.prize_pottery_sherd matches 1.. run function sacks:ui/row {i:1071}
execute if score @s sack.prize_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pufferfish matches 1.. run function sacks:ui/row {i:1072}
execute if score @s sack.pufferfish matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pumpkin matches 1.. run function sacks:ui/row {i:74}
execute if score @s sack.pumpkin matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pumpkin_pie matches 1.. run function sacks:ui/row {i:1074}
execute if score @s sack.pumpkin_pie matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pumpkin_seeds matches 1.. run function sacks:ui/row {i:1075}
execute if score @s sack.pumpkin_seeds matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_banner matches 1.. run function sacks:ui/row {i:141}
execute if score @s sack.purple_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_bed matches 1.. run function sacks:ui/row {i:159}
execute if score @s sack.purple_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_bundle matches 1.. run function sacks:ui/row {i:221}
execute if score @s sack.purple_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_candle matches 1.. run function sacks:ui/row {i:260}
execute if score @s sack.purple_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_carpet matches 1.. run function sacks:ui/row {i:276}
execute if score @s sack.purple_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_concrete matches 1.. run function sacks:ui/row {i:357}
execute if score @s sack.purple_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_concrete_powder matches 1.. run function sacks:ui/row {i:373}
execute if score @s sack.purple_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_concrete_slab matches 1.. run function sacks:ui/row {i:389}
execute if score @s sack.purple_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_concrete_stairs matches 1.. run function sacks:ui/row {i:405}
execute if score @s sack.purple_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_cushion matches 1.. run function sacks:ui/row {i:467}
execute if score @s sack.purple_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_dye matches 1.. run function sacks:ui/row {i:572}
execute if score @s sack.purple_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_glazed_terracotta matches 1.. run function sacks:ui/row {i:678}
execute if score @s sack.purple_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_harness matches 1.. run function sacks:ui/row {i:739}
execute if score @s sack.purple_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_stained_glass matches 1.. run function sacks:ui/row {i:1230}
execute if score @s sack.purple_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_stained_glass_pane matches 1.. run function sacks:ui/row {i:1246}
execute if score @s sack.purple_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_terracotta matches 1.. run function sacks:ui/row {i:1314}
execute if score @s sack.purple_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_wool matches 1.. run function sacks:ui/row {i:1491}
execute if score @s sack.purple_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_wool_slab matches 1.. run function sacks:ui/row {i:1507}
execute if score @s sack.purple_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_wool_stairs matches 1.. run function sacks:ui/row {i:1523}
execute if score @s sack.purple_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purpur_block matches 1.. run function sacks:ui/row {i:1076}
execute if score @s sack.purpur_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purpur_pillar matches 1.. run function sacks:ui/row {i:1077}
execute if score @s sack.purpur_pillar matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purpur_slab matches 1.. run function sacks:ui/row {i:1078}
execute if score @s sack.purpur_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purpur_stairs matches 1.. run function sacks:ui/row {i:1079}
execute if score @s sack.purpur_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.quartz_pillar matches 1.. run function sacks:ui/row {i:1083}
execute if score @s sack.quartz_pillar matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.porkchop matches 1.. run function sacks:ui/row {i:1045}
execute if score @s sack.porkchop matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_concrete_powder matches 1.. run function sacks:ui/row {i:374}
execute if score @s sack.red_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_poplar_leaves matches 1.. run function sacks:ui/row {i:1029}
execute if score @s sack.red_poplar_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_stained_glass_pane matches 1.. run function sacks:ui/row {i:1247}
execute if score @s sack.red_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.scrape_pottery_sherd matches 1.. run function sacks:ui/row {i:1126}
execute if score @s sack.scrape_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sea_pickle matches 1.. run function sacks:ui/row {i:1133}
execute if score @s sack.sea_pickle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sheaf_pottery_sherd matches 1.. run function sacks:ui/row {i:1137}
execute if score @s sack.sheaf_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.shelter_pottery_sherd matches 1.. run function sacks:ui/row {i:1152}
execute if score @s sack.shelter_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.skull_pottery_sherd matches 1.. run function sacks:ui/row {i:1174}
execute if score @s sack.skull_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.snort_pottery_sherd matches 1.. run function sacks:ui/row {i:1204}
execute if score @s sack.snort_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.splash_potion matches 1.. run function sacks:ui/row {i:1214}
execute if score @s sack.splash_potion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_planks matches 1.. run function sacks:ui/row {i:979}
execute if score @s sack.spruce_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_pressure_plate matches 1.. run function sacks:ui/row {i:1060}
execute if score @s sack.spruce_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.sticky_piston matches 1.. run function sacks:ui/row {i:1264}
execute if score @s sack.sticky_piston matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_pickaxe matches 1.. run function sacks:ui/row {i:1272}
execute if score @s sack.stone_pickaxe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_pressure_plate matches 1.. run function sacks:ui/row {i:1273}
execute if score @s sack.stone_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_pale_oak_log matches 1.. run function sacks:ui/row {i:833}
execute if score @s sack.stripped_pale_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_pale_oak_wood matches 1.. run function sacks:ui/row {i:1470}
execute if score @s sack.stripped_pale_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_poplar_log matches 1.. run function sacks:ui/row {i:1032}
execute if score @s sack.stripped_poplar_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_poplar_wood matches 1.. run function sacks:ui/row {i:1042}
execute if score @s sack.stripped_poplar_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_planks matches 1.. run function sacks:ui/row {i:980}
execute if score @s sack.warped_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_pressure_plate matches 1.. run function sacks:ui/row {i:1061}
execute if score @s sack.warped_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_concrete_powder matches 1.. run function sacks:ui/row {i:375}
execute if score @s sack.white_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_stained_glass_pane matches 1.. run function sacks:ui/row {i:1248}
execute if score @s sack.white_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wooden_pickaxe matches 1.. run function sacks:ui/row {i:1474}
execute if score @s sack.wooden_pickaxe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_concrete_powder matches 1.. run function sacks:ui/row {i:376}
execute if score @s sack.yellow_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_poplar_leaves matches 1.. run function sacks:ui/row {i:1030}
execute if score @s sack.yellow_poplar_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_stained_glass_pane matches 1.. run function sacks:ui/row {i:1249}
execute if score @s sack.yellow_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with P.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
