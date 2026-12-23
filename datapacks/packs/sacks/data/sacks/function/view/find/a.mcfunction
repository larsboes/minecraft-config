# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: A","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.abandoned_camp_map matches 1.. run function sacks:ui/row {i:109}
execute if score @s sack.abandoned_camp_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_boat matches 1.. run function sacks:ui/row {i:176}
execute if score @s sack.acacia_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_chest_boat matches 1.. run function sacks:ui/row {i:295}
execute if score @s sack.acacia_chest_boat matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_button matches 1.. run function sacks:ui/row {i:232}
execute if score @s sack.acacia_button matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_door matches 1.. run function sacks:ui/row {i:547}
execute if score @s sack.acacia_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_fence matches 1.. run function sacks:ui/row {i:618}
execute if score @s sack.acacia_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_fence_gate matches 1.. run function sacks:ui/row {i:630}
execute if score @s sack.acacia_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_hanging_sign matches 1.. run function sacks:ui/row {i:722}
execute if score @s sack.acacia_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_leaves matches 1.. run function sacks:ui/row {i:818}
execute if score @s sack.acacia_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_log matches 1.. run function sacks:ui/row {i:48}
execute if score @s sack.acacia_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_planks matches 1.. run function sacks:ui/row {i:984}
execute if score @s sack.acacia_planks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_pressure_plate matches 1.. run function sacks:ui/row {i:1073}
execute if score @s sack.acacia_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.acacia_trapdoor matches 1.. run function sacks:ui/row {i:1354}
execute if score @s sack.acacia_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_wood matches 1.. run function sacks:ui/row {i:1481}
execute if score @s sack.acacia_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.activator_rail matches 1.. run function sacks:ui/row {i:110}
execute if score @s sack.activator_rail matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.allium matches 1.. run function sacks:ui/row {i:111}
execute if score @s sack.allium matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.amethyst_cluster matches 1.. run function sacks:ui/row {i:113}
execute if score @s sack.amethyst_cluster matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.amethyst_shard matches 1.. run function sacks:ui/row {i:23}
execute if score @s sack.amethyst_shard matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ancient_debris matches 1.. run function sacks:ui/row {i:114}
execute if score @s sack.ancient_debris matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.andesite matches 1.. run function sacks:ui/row {i:4}
execute if score @s sack.andesite matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.andesite_slab matches 1.. run function sacks:ui/row {i:115}
execute if score @s sack.andesite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.andesite_stairs matches 1.. run function sacks:ui/row {i:116}
execute if score @s sack.andesite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.andesite_wall matches 1.. run function sacks:ui/row {i:117}
execute if score @s sack.andesite_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.angler_pottery_sherd matches 1.. run function sacks:ui/row {i:118}
execute if score @s sack.angler_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.anvil matches 1.. run function sacks:ui/row {i:119}
execute if score @s sack.anvil matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.apple matches 1.. run function sacks:ui/row {i:55}
execute if score @s sack.apple matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.archer_pottery_sherd matches 1.. run function sacks:ui/row {i:120}
execute if score @s sack.archer_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.armadillo_scute matches 1.. run function sacks:ui/row {i:121}
execute if score @s sack.armadillo_scute matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.armor_stand matches 1.. run function sacks:ui/row {i:122}
execute if score @s sack.armor_stand matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.arms_up_pottery_sherd matches 1.. run function sacks:ui/row {i:123}
execute if score @s sack.arms_up_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.arrow matches 1.. run function sacks:ui/row {i:87}
execute if score @s sack.arrow matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.azalea matches 1.. run function sacks:ui/row {i:125}
execute if score @s sack.azalea matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.azalea_leaves matches 1.. run function sacks:ui/row {i:126}
execute if score @s sack.azalea_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.azure_bluet matches 1.. run function sacks:ui/row {i:127}
execute if score @s sack.azure_bluet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.amethyst_block matches 1.. run function sacks:ui/row {i:112}
execute if score @s sack.amethyst_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.writable_book matches 1.. run function sacks:ui/row {i:1554}
execute if score @s sack.writable_book matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.axolotl_bucket matches 1.. run function sacks:ui/row {i:124}
execute if score @s sack.axolotl_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.buried_ancient_city_map matches 1.. run function sacks:ui/row {i:226}
execute if score @s sack.buried_ancient_city_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.carrot_on_a_stick matches 1.. run function sacks:ui/row {i:285}
execute if score @s sack.carrot_on_a_stick matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chipped_anvil matches 1.. run function sacks:ui/row {i:307}
execute if score @s sack.chipped_anvil matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_axe matches 1.. run function sacks:ui/row {i:425}
execute if score @s sack.copper_axe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_horse_armor matches 1.. run function sacks:ui/row {i:438}
execute if score @s sack.copper_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_nautilus_armor matches 1.. run function sacks:ui/row {i:441}
execute if score @s sack.copper_nautilus_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.damaged_anvil matches 1.. run function sacks:ui/row {i:485}
execute if score @s sack.damaged_anvil matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_axe matches 1.. run function sacks:ui/row {i:528}
execute if score @s sack.diamond_axe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_horse_armor matches 1.. run function sacks:ui/row {i:534}
execute if score @s sack.diamond_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_nautilus_armor matches 1.. run function sacks:ui/row {i:536}
execute if score @s sack.diamond_nautilus_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.enchanted_golden_apple matches 1.. run function sacks:ui/row {i:590}
execute if score @s sack.enchanted_golden_apple matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flint_and_steel matches 1.. run function sacks:ui/row {i:655}
execute if score @s sack.flint_and_steel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flowering_azalea matches 1.. run function sacks:ui/row {i:661}
execute if score @s sack.flowering_azalea matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flowering_azalea_leaves matches 1.. run function sacks:ui/row {i:662}
execute if score @s sack.flowering_azalea_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_apple matches 1.. run function sacks:ui/row {i:699}
execute if score @s sack.golden_apple matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_axe matches 1.. run function sacks:ui/row {i:700}
execute if score @s sack.golden_axe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_horse_armor matches 1.. run function sacks:ui/row {i:707}
execute if score @s sack.golden_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_nautilus_armor matches 1.. run function sacks:ui/row {i:709}
execute if score @s sack.golden_nautilus_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_axe matches 1.. run function sacks:ui/row {i:783}
execute if score @s sack.iron_axe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_horse_armor matches 1.. run function sacks:ui/row {i:792}
execute if score @s sack.iron_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_nautilus_armor matches 1.. run function sacks:ui/row {i:794}
execute if score @s sack.iron_nautilus_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.large_amethyst_bud matches 1.. run function sacks:ui/row {i:808}
execute if score @s sack.large_amethyst_bud matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.leather_horse_armor matches 1.. run function sacks:ui/row {i:816}
execute if score @s sack.leather_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.medium_amethyst_bud matches 1.. run function sacks:ui/row {i:849}
execute if score @s sack.medium_amethyst_bud matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_axe matches 1.. run function sacks:ui/row {i:922}
execute if score @s sack.netherite_axe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_horse_armor matches 1.. run function sacks:ui/row {i:928}
execute if score @s sack.netherite_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_nautilus_armor matches 1.. run function sacks:ui/row {i:931}
execute if score @s sack.netherite_nautilus_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_andesite matches 1.. run function sacks:ui/row {i:1000}
execute if score @s sack.polished_andesite matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_andesite_slab matches 1.. run function sacks:ui/row {i:1001}
execute if score @s sack.polished_andesite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_andesite_stairs matches 1.. run function sacks:ui/row {i:1002}
execute if score @s sack.polished_andesite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.respawn_anchor matches 1.. run function sacks:ui/row {i:1132}
execute if score @s sack.respawn_anchor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.small_amethyst_bud matches 1.. run function sacks:ui/row {i:1211}
execute if score @s sack.small_amethyst_bud matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spectral_arrow matches 1.. run function sacks:ui/row {i:1239}
execute if score @s sack.spectral_arrow matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_axe matches 1.. run function sacks:ui/row {i:1292}
execute if score @s sack.stone_axe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_acacia_log matches 1.. run function sacks:ui/row {i:836}
execute if score @s sack.stripped_acacia_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_acacia_wood matches 1.. run function sacks:ui/row {i:1490}
execute if score @s sack.stripped_acacia_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tipped_arrow matches 1.. run function sacks:ui/row {i:1347}
execute if score @s sack.tipped_arrow matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_fungus_on_a_stick matches 1.. run function sacks:ui/row {i:666}
execute if score @s sack.warped_fungus_on_a_stick matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wolf_armor matches 1.. run function sacks:ui/row {i:1480}
execute if score @s sack.wolf_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wooden_axe matches 1.. run function sacks:ui/row {i:1499}
execute if score @s sack.wooden_axe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with A.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
