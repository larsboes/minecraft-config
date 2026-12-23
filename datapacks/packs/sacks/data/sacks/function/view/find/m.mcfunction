# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: M","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.abandoned_camp_map matches 1.. run function sacks:ui/row {i:109}
execute if score @s sack.abandoned_camp_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_mosaic matches 1.. run function sacks:ui/row {i:856}
execute if score @s sack.bamboo_mosaic matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_mosaic_slab matches 1.. run function sacks:ui/row {i:857}
execute if score @s sack.bamboo_mosaic_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_mosaic_stairs matches 1.. run function sacks:ui/row {i:858}
execute if score @s sack.bamboo_mosaic_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bone_meal matches 1.. run function sacks:ui/row {i:83}
execute if score @s sack.bone_meal matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_mushroom matches 1.. run function sacks:ui/row {i:874}
execute if score @s sack.brown_mushroom matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_mushroom_block matches 1.. run function sacks:ui/row {i:876}
execute if score @s sack.brown_mushroom_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_ancient_city_map matches 1.. run function sacks:ui/row {i:226}
execute if score @s sack.buried_ancient_city_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_mineshaft_map matches 1.. run function sacks:ui/row {i:227}
execute if score @s sack.buried_mineshaft_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_treasure_map matches 1.. run function sacks:ui/row {i:228}
execute if score @s sack.buried_treasure_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_trial_chambers_map matches 1.. run function sacks:ui/row {i:229}
execute if score @s sack.buried_trial_chambers_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cooked_mutton matches 1.. run function sacks:ui/row {i:420}
execute if score @s sack.cooked_mutton matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.desert_pyramid_map matches 1.. run function sacks:ui/row {i:525}
execute if score @s sack.desert_pyramid_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.desert_village_map matches 1.. run function sacks:ui/row {i:526}
execute if score @s sack.desert_village_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.map matches 1.. run function sacks:ui/row {i:848}
execute if score @s sack.map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.field_masoned_banner_pattern matches 1.. run function sacks:ui/row {i:644}
execute if score @s sack.field_masoned_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glistering_melon_slice matches 1.. run function sacks:ui/row {i:689}
execute if score @s sack.glistering_melon_slice matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_mossy_stone_bricks matches 1.. run function sacks:ui/row {i:780}
execute if score @s sack.infested_mossy_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_pyramid_map matches 1.. run function sacks:ui/row {i:1103}
execute if score @s sack.jungle_pyramid_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mace matches 1.. run function sacks:ui/row {i:846}
execute if score @s sack.mace matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_banner matches 1.. run function sacks:ui/row {i:138}
execute if score @s sack.magenta_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_bed matches 1.. run function sacks:ui/row {i:156}
execute if score @s sack.magenta_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_bundle matches 1.. run function sacks:ui/row {i:219}
execute if score @s sack.magenta_bundle matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.magenta_dye matches 1.. run function sacks:ui/row {i:576}
execute if score @s sack.magenta_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_glazed_terracotta matches 1.. run function sacks:ui/row {i:682}
execute if score @s sack.magenta_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_harness matches 1.. run function sacks:ui/row {i:743}
execute if score @s sack.magenta_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_stained_glass matches 1.. run function sacks:ui/row {i:1254}
execute if score @s sack.magenta_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_stained_glass_pane matches 1.. run function sacks:ui/row {i:1270}
execute if score @s sack.magenta_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_terracotta matches 1.. run function sacks:ui/row {i:1338}
execute if score @s sack.magenta_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_wool matches 1.. run function sacks:ui/row {i:1515}
execute if score @s sack.magenta_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_wool_slab matches 1.. run function sacks:ui/row {i:1531}
execute if score @s sack.magenta_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_wool_stairs matches 1.. run function sacks:ui/row {i:1547}
execute if score @s sack.magenta_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magma_block matches 1.. run function sacks:ui/row {i:847}
execute if score @s sack.magma_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magma_cream matches 1.. run function sacks:ui/row {i:101}
execute if score @s sack.magma_cream matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_boat matches 1.. run function sacks:ui/row {i:181}
execute if score @s sack.mangrove_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_chest_boat matches 1.. run function sacks:ui/row {i:300}
execute if score @s sack.mangrove_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_button matches 1.. run function sacks:ui/row {i:239}
execute if score @s sack.mangrove_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_door matches 1.. run function sacks:ui/row {i:554}
execute if score @s sack.mangrove_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_fence matches 1.. run function sacks:ui/row {i:625}
execute if score @s sack.mangrove_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_fence_gate matches 1.. run function sacks:ui/row {i:637}
execute if score @s sack.mangrove_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_hanging_sign matches 1.. run function sacks:ui/row {i:729}
execute if score @s sack.mangrove_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_leaves matches 1.. run function sacks:ui/row {i:823}
execute if score @s sack.mangrove_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_log matches 1.. run function sacks:ui/row {i:50}
execute if score @s sack.mangrove_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_planks matches 1.. run function sacks:ui/row {i:991}
execute if score @s sack.mangrove_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_pressure_plate matches 1.. run function sacks:ui/row {i:1080}
execute if score @s sack.mangrove_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_propagule matches 1.. run function sacks:ui/row {i:64}
execute if score @s sack.mangrove_propagule matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_roots matches 1.. run function sacks:ui/row {i:1135}
execute if score @s sack.mangrove_roots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_shelf matches 1.. run function sacks:ui/row {i:1169}
execute if score @s sack.mangrove_shelf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_sign matches 1.. run function sacks:ui/row {i:1189}
execute if score @s sack.mangrove_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_slab matches 1.. run function sacks:ui/row {i:1205}
execute if score @s sack.mangrove_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_stairs matches 1.. run function sacks:ui/row {i:1284}
execute if score @s sack.mangrove_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_trapdoor matches 1.. run function sacks:ui/row {i:1361}
execute if score @s sack.mangrove_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_wood matches 1.. run function sacks:ui/row {i:1486}
execute if score @s sack.mangrove_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.filled_map matches 1.. run function sacks:ui/row {i:645}
execute if score @s sack.filled_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.medium_amethyst_bud matches 1.. run function sacks:ui/row {i:849}
execute if score @s sack.medium_amethyst_bud matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.melon matches 1.. run function sacks:ui/row {i:850}
execute if score @s sack.melon matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.melon_seeds matches 1.. run function sacks:ui/row {i:851}
execute if score @s sack.melon_seeds matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.melon_slice matches 1.. run function sacks:ui/row {i:73}
execute if score @s sack.melon_slice matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.milk_bucket matches 1.. run function sacks:ui/row {i:852}
execute if score @s sack.milk_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.minecart matches 1.. run function sacks:ui/row {i:853}
execute if score @s sack.minecart matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chest_minecart matches 1.. run function sacks:ui/row {i:304}
execute if score @s sack.chest_minecart matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.furnace_minecart matches 1.. run function sacks:ui/row {i:668}
execute if score @s sack.furnace_minecart matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.hopper_minecart matches 1.. run function sacks:ui/row {i:761}
execute if score @s sack.hopper_minecart matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tnt_minecart matches 1.. run function sacks:ui/row {i:1349}
execute if score @s sack.tnt_minecart matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.miner_pottery_sherd matches 1.. run function sacks:ui/row {i:854}
execute if score @s sack.miner_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.moss_block matches 1.. run function sacks:ui/row {i:42}
execute if score @s sack.moss_block matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.mud matches 1.. run function sacks:ui/row {i:36}
execute if score @s sack.mud matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mud_brick_slab matches 1.. run function sacks:ui/row {i:869}
execute if score @s sack.mud_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mud_brick_stairs matches 1.. run function sacks:ui/row {i:870}
execute if score @s sack.mud_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mud_brick_wall matches 1.. run function sacks:ui/row {i:871}
execute if score @s sack.mud_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mud_bricks matches 1.. run function sacks:ui/row {i:872}
execute if score @s sack.mud_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.muddy_mangrove_roots matches 1.. run function sacks:ui/row {i:873}
execute if score @s sack.muddy_mangrove_roots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mushroom_stem matches 1.. run function sacks:ui/row {i:878}
execute if score @s sack.mushroom_stem matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mushroom_stew matches 1.. run function sacks:ui/row {i:879}
execute if score @s sack.mushroom_stew matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_11 matches 1.. run function sacks:ui/row {i:880}
execute if score @s sack.music_disc_11 matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_13 matches 1.. run function sacks:ui/row {i:881}
execute if score @s sack.music_disc_13 matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_5 matches 1.. run function sacks:ui/row {i:882}
execute if score @s sack.music_disc_5 matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_blocks matches 1.. run function sacks:ui/row {i:883}
execute if score @s sack.music_disc_blocks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_bounce matches 1.. run function sacks:ui/row {i:884}
execute if score @s sack.music_disc_bounce matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_cat matches 1.. run function sacks:ui/row {i:885}
execute if score @s sack.music_disc_cat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_chirp matches 1.. run function sacks:ui/row {i:886}
execute if score @s sack.music_disc_chirp matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_creator matches 1.. run function sacks:ui/row {i:887}
execute if score @s sack.music_disc_creator matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_creator_music_box matches 1.. run function sacks:ui/row {i:888}
execute if score @s sack.music_disc_creator_music_box matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_far matches 1.. run function sacks:ui/row {i:889}
execute if score @s sack.music_disc_far matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_flurry matches 1.. run function sacks:ui/row {i:890}
execute if score @s sack.music_disc_flurry matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_lava_chicken matches 1.. run function sacks:ui/row {i:891}
execute if score @s sack.music_disc_lava_chicken matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_mall matches 1.. run function sacks:ui/row {i:892}
execute if score @s sack.music_disc_mall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_mellohi matches 1.. run function sacks:ui/row {i:893}
execute if score @s sack.music_disc_mellohi matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_otherside matches 1.. run function sacks:ui/row {i:894}
execute if score @s sack.music_disc_otherside matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_pigstep matches 1.. run function sacks:ui/row {i:895}
execute if score @s sack.music_disc_pigstep matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_precipice matches 1.. run function sacks:ui/row {i:896}
execute if score @s sack.music_disc_precipice matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_relic matches 1.. run function sacks:ui/row {i:897}
execute if score @s sack.music_disc_relic matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_stal matches 1.. run function sacks:ui/row {i:898}
execute if score @s sack.music_disc_stal matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_strad matches 1.. run function sacks:ui/row {i:899}
execute if score @s sack.music_disc_strad matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_tears matches 1.. run function sacks:ui/row {i:900}
execute if score @s sack.music_disc_tears matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_wait matches 1.. run function sacks:ui/row {i:901}
execute if score @s sack.music_disc_wait matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.music_disc_ward matches 1.. run function sacks:ui/row {i:902}
execute if score @s sack.music_disc_ward matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mycelium matches 1.. run function sacks:ui/row {i:904}
execute if score @s sack.mycelium matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ocean_monument_map matches 1.. run function sacks:ui/row {i:942}
execute if score @s sack.ocean_monument_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.packed_mud matches 1.. run function sacks:ui/row {i:969}
execute if score @s sack.packed_mud matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_hanging_moss matches 1.. run function sacks:ui/row {i:971}
execute if score @s sack.pale_hanging_moss matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_moss_block matches 1.. run function sacks:ui/row {i:972}
execute if score @s sack.pale_moss_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_moss_carpet matches 1.. run function sacks:ui/row {i:973}
execute if score @s sack.pale_moss_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.phantom_membrane matches 1.. run function sacks:ui/row {i:93}
execute if score @s sack.phantom_membrane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.plains_village_map matches 1.. run function sacks:ui/row {i:983}
execute if score @s sack.plains_village_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mutton matches 1.. run function sacks:ui/row {i:903}
execute if score @s sack.mutton matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_mushroom matches 1.. run function sacks:ui/row {i:875}
execute if score @s sack.red_mushroom matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_mushroom_block matches 1.. run function sacks:ui/row {i:877}
execute if score @s sack.red_mushroom_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.savanna_village_map matches 1.. run function sacks:ui/row {i:1147}
execute if score @s sack.savanna_village_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.shelf_mushroom matches 1.. run function sacks:ui/row {i:1174}
execute if score @s sack.shelf_mushroom matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.snowy_village_map matches 1.. run function sacks:ui/row {i:1235}
execute if score @s sack.snowy_village_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_mangrove_log matches 1.. run function sacks:ui/row {i:841}
execute if score @s sack.stripped_mangrove_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_mangrove_wood matches 1.. run function sacks:ui/row {i:1495}
execute if score @s sack.stripped_mangrove_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.swamp_hut_map matches 1.. run function sacks:ui/row {i:1323}
execute if score @s sack.swamp_hut_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.taiga_village_map matches 1.. run function sacks:ui/row {i:1325}
execute if score @s sack.taiga_village_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warm_ocean_ruins_map matches 1.. run function sacks:ui/row {i:1394}
execute if score @s sack.warm_ocean_ruins_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.woodland_mansion_map matches 1.. run function sacks:ui/row {i:1505}
execute if score @s sack.woodland_mansion_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with M.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
