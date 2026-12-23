# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 61
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"block/oak_planks"},{"text":" Wood","color":"gold"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players set #pt sacks.calc 0
scoreboard players operation #pt sacks.calc += @s sack.stripped_bamboo_block
scoreboard players operation #pt sacks.calc += @s sack.acacia_boat
scoreboard players operation #pt sacks.calc += @s sack.birch_boat
scoreboard players operation #pt sacks.calc += @s sack.cherry_boat
scoreboard players operation #pt sacks.calc += @s sack.dark_oak_boat
scoreboard players operation #pt sacks.calc += @s sack.jungle_boat
scoreboard players operation #pt sacks.calc += @s sack.mangrove_boat
scoreboard players operation #pt sacks.calc += @s sack.oak_boat
scoreboard players operation #pt sacks.calc += @s sack.pale_oak_boat
scoreboard players operation #pt sacks.calc += @s sack.spruce_boat
scoreboard players operation #pt sacks.calc += @s sack.acacia_button
scoreboard players operation #pt sacks.calc += @s sack.bamboo_button
scoreboard players operation #pt sacks.calc += @s sack.birch_button
scoreboard players operation #pt sacks.calc += @s sack.cherry_button
scoreboard players operation #pt sacks.calc += @s sack.crimson_button
scoreboard players operation #pt sacks.calc += @s sack.dark_oak_button
scoreboard players operation #pt sacks.calc += @s sack.jungle_button
scoreboard players operation #pt sacks.calc += @s sack.mangrove_button
scoreboard players operation #pt sacks.calc += @s sack.oak_button
scoreboard players operation #pt sacks.calc += @s sack.pale_oak_button
scoreboard players operation #pt sacks.calc += @s sack.spruce_button
scoreboard players operation #pt sacks.calc += @s sack.warped_button
scoreboard players operation #pt sacks.calc += @s sack.acacia_chest_boat
scoreboard players operation #pt sacks.calc += @s sack.birch_chest_boat
scoreboard players operation #pt sacks.calc += @s sack.cherry_chest_boat
scoreboard players operation #pt sacks.calc += @s sack.dark_oak_chest_boat
scoreboard players operation #pt sacks.calc += @s sack.jungle_chest_boat
scoreboard players operation #pt sacks.calc += @s sack.mangrove_chest_boat
scoreboard players operation #pt sacks.calc += @s sack.oak_chest_boat
scoreboard players operation #pt sacks.calc += @s sack.pale_oak_chest_boat
scoreboard players operation #pt sacks.calc += @s sack.spruce_chest_boat
scoreboard players operation #pt sacks.calc += @s sack.bamboo_chest_raft
scoreboard players operation #pt sacks.calc += @s sack.acacia_door
scoreboard players operation #pt sacks.calc += @s sack.bamboo_door
scoreboard players operation #pt sacks.calc += @s sack.birch_door
scoreboard players operation #pt sacks.calc += @s sack.cherry_door
scoreboard players operation #pt sacks.calc += @s sack.crimson_door
scoreboard players operation #pt sacks.calc += @s sack.dark_oak_door
scoreboard players operation #pt sacks.calc += @s sack.jungle_door
scoreboard players operation #pt sacks.calc += @s sack.mangrove_door
scoreboard players operation #pt sacks.calc += @s sack.oak_door
scoreboard players operation #pt sacks.calc += @s sack.pale_oak_door
scoreboard players operation #pt sacks.calc += @s sack.spruce_door
scoreboard players operation #pt sacks.calc += @s sack.warped_door
scoreboard players operation #pt sacks.calc += @s sack.acacia_fence
scoreboard players operation #pt sacks.calc += @s sack.bamboo_fence
scoreboard players operation #pt sacks.calc += @s sack.birch_fence
scoreboard players operation #pt sacks.calc += @s sack.cherry_fence
scoreboard players operation #pt sacks.calc += @s sack.crimson_fence
scoreboard players operation #pt sacks.calc += @s sack.dark_oak_fence
scoreboard players operation #pt sacks.calc += @s sack.jungle_fence
scoreboard players operation #pt sacks.calc += @s sack.mangrove_fence
scoreboard players operation #pt sacks.calc += @s sack.oak_fence
scoreboard players operation #pt sacks.calc += @s sack.pale_oak_fence
scoreboard players operation #pt sacks.calc += @s sack.spruce_fence
scoreboard players operation #pt sacks.calc += @s sack.warped_fence
scoreboard players operation #pt sacks.calc += @s sack.acacia_fence_gate
scoreboard players operation #pt sacks.calc += @s sack.bamboo_fence_gate
scoreboard players operation #pt sacks.calc += @s sack.birch_fence_gate
scoreboard players operation #pt sacks.calc += @s sack.cherry_fence_gate
scoreboard players operation #pt sacks.calc += @s sack.crimson_fence_gate
scoreboard players operation #pt sacks.calc += @s sack.dark_oak_fence_gate
scoreboard players operation #pt sacks.calc += @s sack.jungle_fence_gate
scoreboard players operation #pt sacks.calc += @s sack.mangrove_fence_gate
scoreboard players operation #pt sacks.calc += @s sack.oak_fence_gate
scoreboard players operation #pt sacks.calc += @s sack.pale_oak_fence_gate
scoreboard players operation #pt sacks.calc += @s sack.spruce_fence_gate
scoreboard players operation #pt sacks.calc += @s sack.warped_fence_gate
scoreboard players operation #pt sacks.calc += @s sack.acacia_hanging_sign
scoreboard players operation #pt sacks.calc += @s sack.bamboo_hanging_sign
scoreboard players operation #pt sacks.calc += @s sack.birch_hanging_sign
scoreboard players operation #pt sacks.calc += @s sack.cherry_hanging_sign
scoreboard players operation #pt sacks.calc += @s sack.crimson_hanging_sign
scoreboard players operation #pt sacks.calc += @s sack.dark_oak_hanging_sign
scoreboard players operation #pt sacks.calc += @s sack.jungle_hanging_sign
scoreboard players operation #pt sacks.calc += @s sack.mangrove_hanging_sign
scoreboard players operation #pt sacks.calc += @s sack.oak_hanging_sign
scoreboard players operation #pt sacks.calc += @s sack.pale_oak_hanging_sign
scoreboard players operation #pt sacks.calc += @s sack.spruce_hanging_sign
scoreboard players operation #pt sacks.calc += @s sack.warped_hanging_sign
scoreboard players operation #pt sacks.calc += @s sack.crimson_hyphae
scoreboard players operation #pt sacks.calc += @s sack.stripped_crimson_hyphae
scoreboard players operation #pt sacks.calc += @s sack.stripped_warped_hyphae
scoreboard players operation #pt sacks.calc += @s sack.warped_hyphae
scoreboard players operation #pt sacks.calc += @s sack.stripped_acacia_log
scoreboard players operation #pt sacks.calc += @s sack.stripped_birch_log
scoreboard players operation #pt sacks.calc += @s sack.stripped_cherry_log
scoreboard players operation #pt sacks.calc += @s sack.stripped_dark_oak_log
scoreboard players operation #pt sacks.calc += @s sack.stripped_jungle_log
scoreboard players operation #pt sacks.calc += @s sack.stripped_mangrove_log
scoreboard players operation #pt sacks.calc += @s sack.stripped_oak_log
scoreboard players operation #pt sacks.calc += @s sack.stripped_pale_oak_log
scoreboard players operation #pt sacks.calc += @s sack.stripped_spruce_log
scoreboard players operation #pt sacks.calc += @s sack.bamboo_mosaic
scoreboard players operation #pt sacks.calc += @s sack.bamboo_mosaic_slab
scoreboard players operation #pt sacks.calc += @s sack.bamboo_mosaic_stairs
scoreboard players operation #pt sacks.calc += @s sack.mushroom_stem
scoreboard players operation #pt sacks.calc += @s sack.acacia_planks
scoreboard players operation #pt sacks.calc += @s sack.bamboo_planks
scoreboard players operation #pt sacks.calc += @s sack.birch_planks
scoreboard players operation #pt sacks.calc += @s sack.cherry_planks
scoreboard players operation #pt sacks.calc += @s sack.crimson_planks
scoreboard players operation #pt sacks.calc += @s sack.dark_oak_planks
scoreboard players operation #pt sacks.calc += @s sack.jungle_planks
scoreboard players operation #pt sacks.calc += @s sack.mangrove_planks
scoreboard players operation #pt sacks.calc += @s sack.oak_planks
scoreboard players operation #pt sacks.calc += @s sack.pale_oak_planks
scoreboard players operation #pt sacks.calc += @s sack.spruce_planks
scoreboard players operation #pt sacks.calc += @s sack.warped_planks
scoreboard players operation #pt sacks.calc += @s sack.poplar_boat
scoreboard players operation #pt sacks.calc += @s sack.poplar_button
scoreboard players operation #pt sacks.calc += @s sack.poplar_chest_boat
scoreboard players operation #pt sacks.calc += @s sack.poplar_door
scoreboard players operation #pt sacks.calc += @s sack.poplar_fence
scoreboard players operation #pt sacks.calc += @s sack.poplar_fence_gate
scoreboard players operation #pt sacks.calc += @s sack.poplar_hanging_sign
scoreboard players operation #pt sacks.calc += @s sack.poplar_log
scoreboard players operation #pt sacks.calc += @s sack.stripped_poplar_log
scoreboard players operation #pt sacks.calc += @s sack.poplar_planks
scoreboard players operation #pt sacks.calc += @s sack.poplar_pressure_plate
scoreboard players operation #pt sacks.calc += @s sack.poplar_shelf
scoreboard players operation #pt sacks.calc += @s sack.poplar_sign
scoreboard players operation #pt sacks.calc += @s sack.poplar_slab
scoreboard players operation #pt sacks.calc += @s sack.poplar_stairs
scoreboard players operation #pt sacks.calc += @s sack.poplar_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.poplar_wood
scoreboard players operation #pt sacks.calc += @s sack.stripped_poplar_wood
scoreboard players operation #pt sacks.calc += @s sack.acacia_pressure_plate
scoreboard players operation #pt sacks.calc += @s sack.bamboo_pressure_plate
scoreboard players operation #pt sacks.calc += @s sack.birch_pressure_plate
scoreboard players operation #pt sacks.calc += @s sack.cherry_pressure_plate
scoreboard players operation #pt sacks.calc += @s sack.crimson_pressure_plate
scoreboard players operation #pt sacks.calc += @s sack.dark_oak_pressure_plate
scoreboard players operation #pt sacks.calc += @s sack.jungle_pressure_plate
scoreboard players operation #pt sacks.calc += @s sack.mangrove_pressure_plate
scoreboard players operation #pt sacks.calc += @s sack.oak_pressure_plate
scoreboard players operation #pt sacks.calc += @s sack.pale_oak_pressure_plate
scoreboard players operation #pt sacks.calc += @s sack.spruce_pressure_plate
scoreboard players operation #pt sacks.calc += @s sack.warped_pressure_plate
scoreboard players operation #pt sacks.calc += @s sack.bamboo_raft
scoreboard players operation #pt sacks.calc += @s sack.acacia_shelf
scoreboard players operation #pt sacks.calc += @s sack.bamboo_shelf
scoreboard players operation #pt sacks.calc += @s sack.birch_shelf
scoreboard players operation #pt sacks.calc += @s sack.cherry_shelf
scoreboard players operation #pt sacks.calc += @s sack.crimson_shelf
scoreboard players operation #pt sacks.calc += @s sack.dark_oak_shelf
scoreboard players operation #pt sacks.calc += @s sack.jungle_shelf
scoreboard players operation #pt sacks.calc += @s sack.mangrove_shelf
scoreboard players operation #pt sacks.calc += @s sack.oak_shelf
scoreboard players operation #pt sacks.calc += @s sack.pale_oak_shelf
scoreboard players operation #pt sacks.calc += @s sack.spruce_shelf
scoreboard players operation #pt sacks.calc += @s sack.warped_shelf
scoreboard players operation #pt sacks.calc += @s sack.acacia_sign
scoreboard players operation #pt sacks.calc += @s sack.bamboo_sign
scoreboard players operation #pt sacks.calc += @s sack.birch_sign
scoreboard players operation #pt sacks.calc += @s sack.cherry_sign
scoreboard players operation #pt sacks.calc += @s sack.crimson_sign
scoreboard players operation #pt sacks.calc += @s sack.dark_oak_sign
scoreboard players operation #pt sacks.calc += @s sack.jungle_sign
scoreboard players operation #pt sacks.calc += @s sack.mangrove_sign
scoreboard players operation #pt sacks.calc += @s sack.oak_sign
scoreboard players operation #pt sacks.calc += @s sack.pale_oak_sign
scoreboard players operation #pt sacks.calc += @s sack.spruce_sign
scoreboard players operation #pt sacks.calc += @s sack.warped_sign
scoreboard players operation #pt sacks.calc += @s sack.acacia_slab
scoreboard players operation #pt sacks.calc += @s sack.bamboo_slab
scoreboard players operation #pt sacks.calc += @s sack.birch_slab
scoreboard players operation #pt sacks.calc += @s sack.cherry_slab
scoreboard players operation #pt sacks.calc += @s sack.crimson_slab
scoreboard players operation #pt sacks.calc += @s sack.dark_oak_slab
scoreboard players operation #pt sacks.calc += @s sack.jungle_slab
scoreboard players operation #pt sacks.calc += @s sack.mangrove_slab
scoreboard players operation #pt sacks.calc += @s sack.oak_slab
scoreboard players operation #pt sacks.calc += @s sack.pale_oak_slab
scoreboard players operation #pt sacks.calc += @s sack.spruce_slab
scoreboard players operation #pt sacks.calc += @s sack.warped_slab
scoreboard players operation #pt sacks.calc += @s sack.acacia_stairs
scoreboard players operation #pt sacks.calc += @s sack.bamboo_stairs
scoreboard players operation #pt sacks.calc += @s sack.birch_stairs
scoreboard players operation #pt sacks.calc += @s sack.cherry_stairs
scoreboard players operation #pt sacks.calc += @s sack.crimson_stairs
scoreboard players operation #pt sacks.calc += @s sack.dark_oak_stairs
scoreboard players operation #pt sacks.calc += @s sack.jungle_stairs
scoreboard players operation #pt sacks.calc += @s sack.mangrove_stairs
scoreboard players operation #pt sacks.calc += @s sack.oak_stairs
scoreboard players operation #pt sacks.calc += @s sack.pale_oak_stairs
scoreboard players operation #pt sacks.calc += @s sack.spruce_stairs
scoreboard players operation #pt sacks.calc += @s sack.warped_stairs
scoreboard players operation #pt sacks.calc += @s sack.stripped_crimson_stem
scoreboard players operation #pt sacks.calc += @s sack.stripped_warped_stem
scoreboard players operation #pt sacks.calc += @s sack.acacia_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.bamboo_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.birch_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.cherry_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.crimson_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.dark_oak_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.jungle_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.mangrove_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.oak_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.pale_oak_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.spruce_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.warped_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.acacia_wood
scoreboard players operation #pt sacks.calc += @s sack.birch_wood
scoreboard players operation #pt sacks.calc += @s sack.cherry_wood
scoreboard players operation #pt sacks.calc += @s sack.dark_oak_wood
scoreboard players operation #pt sacks.calc += @s sack.jungle_wood
scoreboard players operation #pt sacks.calc += @s sack.mangrove_wood
scoreboard players operation #pt sacks.calc += @s sack.oak_wood
scoreboard players operation #pt sacks.calc += @s sack.pale_oak_wood
scoreboard players operation #pt sacks.calc += @s sack.spruce_wood
scoreboard players operation #pt sacks.calc += @s sack.stripped_acacia_wood
scoreboard players operation #pt sacks.calc += @s sack.stripped_birch_wood
scoreboard players operation #pt sacks.calc += @s sack.stripped_cherry_wood
scoreboard players operation #pt sacks.calc += @s sack.stripped_dark_oak_wood
scoreboard players operation #pt sacks.calc += @s sack.stripped_jungle_wood
scoreboard players operation #pt sacks.calc += @s sack.stripped_mangrove_wood
scoreboard players operation #pt sacks.calc += @s sack.stripped_oak_wood
scoreboard players operation #pt sacks.calc += @s sack.stripped_pale_oak_wood
scoreboard players operation #pt sacks.calc += @s sack.stripped_spruce_wood
scoreboard players operation #v sacks.calc = #pt sacks.calc
function sacks:fmt
data modify storage sacks:arg total set from storage sacks:fmt out
execute if score #pt sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored here yet. Store everything or Import fills it.","color":"gray"},"width":300}
execute if score #pt sacks.calc matches 1.. run function sacks:ui/part/vault_group_status/v_wood with storage sacks:arg
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
execute if score @s sack.stripped_bamboo_block matches 1.. run function sacks:ui/row {i:175}
execute if score @s sack.acacia_boat matches 1.. run function sacks:ui/row {i:176}
execute if score @s sack.birch_boat matches 1.. run function sacks:ui/row {i:177}
execute if score @s sack.cherry_boat matches 1.. run function sacks:ui/row {i:178}
execute if score @s sack.dark_oak_boat matches 1.. run function sacks:ui/row {i:179}
execute if score @s sack.jungle_boat matches 1.. run function sacks:ui/row {i:180}
execute if score @s sack.mangrove_boat matches 1.. run function sacks:ui/row {i:181}
execute if score @s sack.oak_boat matches 1.. run function sacks:ui/row {i:182}
execute if score @s sack.pale_oak_boat matches 1.. run function sacks:ui/row {i:183}
execute if score @s sack.spruce_boat matches 1.. run function sacks:ui/row {i:184}
execute if score @s sack.acacia_button matches 1.. run function sacks:ui/row {i:231}
execute if score @s sack.bamboo_button matches 1.. run function sacks:ui/row {i:232}
execute if score @s sack.birch_button matches 1.. run function sacks:ui/row {i:233}
execute if score @s sack.cherry_button matches 1.. run function sacks:ui/row {i:234}
execute if score @s sack.crimson_button matches 1.. run function sacks:ui/row {i:235}
execute if score @s sack.dark_oak_button matches 1.. run function sacks:ui/row {i:236}
execute if score @s sack.jungle_button matches 1.. run function sacks:ui/row {i:237}
execute if score @s sack.mangrove_button matches 1.. run function sacks:ui/row {i:238}
execute if score @s sack.oak_button matches 1.. run function sacks:ui/row {i:239}
execute if score @s sack.pale_oak_button matches 1.. run function sacks:ui/row {i:240}
execute if score @s sack.spruce_button matches 1.. run function sacks:ui/row {i:241}
execute if score @s sack.warped_button matches 1.. run function sacks:ui/row {i:242}
execute if score @s sack.acacia_chest_boat matches 1.. run function sacks:ui/row {i:290}
execute if score @s sack.birch_chest_boat matches 1.. run function sacks:ui/row {i:291}
execute if score @s sack.cherry_chest_boat matches 1.. run function sacks:ui/row {i:292}
execute if score @s sack.dark_oak_chest_boat matches 1.. run function sacks:ui/row {i:293}
execute if score @s sack.jungle_chest_boat matches 1.. run function sacks:ui/row {i:294}
execute if score @s sack.mangrove_chest_boat matches 1.. run function sacks:ui/row {i:295}
execute if score @s sack.oak_chest_boat matches 1.. run function sacks:ui/row {i:296}
execute if score @s sack.pale_oak_chest_boat matches 1.. run function sacks:ui/row {i:297}
execute if score @s sack.spruce_chest_boat matches 1.. run function sacks:ui/row {i:298}
execute if score @s sack.bamboo_chest_raft matches 1.. run function sacks:ui/row {i:300}
execute if score @s sack.acacia_door matches 1.. run function sacks:ui/row {i:540}
execute if score @s sack.bamboo_door matches 1.. run function sacks:ui/row {i:541}
execute if score @s sack.birch_door matches 1.. run function sacks:ui/row {i:542}
execute if score @s sack.cherry_door matches 1.. run function sacks:ui/row {i:543}
execute if score @s sack.crimson_door matches 1.. run function sacks:ui/row {i:544}
execute if score @s sack.dark_oak_door matches 1.. run function sacks:ui/row {i:545}
execute if score @s sack.jungle_door matches 1.. run function sacks:ui/row {i:546}
execute if score @s sack.mangrove_door matches 1.. run function sacks:ui/row {i:547}
execute if score @s sack.oak_door matches 1.. run function sacks:ui/row {i:548}
execute if score @s sack.pale_oak_door matches 1.. run function sacks:ui/row {i:549}
execute if score @s sack.spruce_door matches 1.. run function sacks:ui/row {i:550}
execute if score @s sack.warped_door matches 1.. run function sacks:ui/row {i:551}
execute if score @s sack.acacia_fence matches 1.. run function sacks:ui/row {i:611}
execute if score @s sack.bamboo_fence matches 1.. run function sacks:ui/row {i:612}
execute if score @s sack.birch_fence matches 1.. run function sacks:ui/row {i:613}
execute if score @s sack.cherry_fence matches 1.. run function sacks:ui/row {i:614}
execute if score @s sack.crimson_fence matches 1.. run function sacks:ui/row {i:615}
execute if score @s sack.dark_oak_fence matches 1.. run function sacks:ui/row {i:616}
execute if score @s sack.jungle_fence matches 1.. run function sacks:ui/row {i:617}
execute if score @s sack.mangrove_fence matches 1.. run function sacks:ui/row {i:618}
execute if score @s sack.oak_fence matches 1.. run function sacks:ui/row {i:619}
execute if score @s sack.pale_oak_fence matches 1.. run function sacks:ui/row {i:620}
execute if score @s sack.spruce_fence matches 1.. run function sacks:ui/row {i:621}
execute if score @s sack.warped_fence matches 1.. run function sacks:ui/row {i:622}
execute if score @s sack.acacia_fence_gate matches 1.. run function sacks:ui/row {i:623}
execute if score @s sack.bamboo_fence_gate matches 1.. run function sacks:ui/row {i:624}
execute if score @s sack.birch_fence_gate matches 1.. run function sacks:ui/row {i:625}
execute if score @s sack.cherry_fence_gate matches 1.. run function sacks:ui/row {i:626}
execute if score @s sack.crimson_fence_gate matches 1.. run function sacks:ui/row {i:627}
execute if score @s sack.dark_oak_fence_gate matches 1.. run function sacks:ui/row {i:628}
execute if score @s sack.jungle_fence_gate matches 1.. run function sacks:ui/row {i:629}
execute if score @s sack.mangrove_fence_gate matches 1.. run function sacks:ui/row {i:630}
execute if score @s sack.oak_fence_gate matches 1.. run function sacks:ui/row {i:631}
execute if score @s sack.pale_oak_fence_gate matches 1.. run function sacks:ui/row {i:632}
execute if score @s sack.spruce_fence_gate matches 1.. run function sacks:ui/row {i:633}
execute if score @s sack.warped_fence_gate matches 1.. run function sacks:ui/row {i:634}
execute if score @s sack.acacia_hanging_sign matches 1.. run function sacks:ui/row {i:715}
execute if score @s sack.bamboo_hanging_sign matches 1.. run function sacks:ui/row {i:716}
execute if score @s sack.birch_hanging_sign matches 1.. run function sacks:ui/row {i:717}
execute if score @s sack.cherry_hanging_sign matches 1.. run function sacks:ui/row {i:718}
execute if score @s sack.crimson_hanging_sign matches 1.. run function sacks:ui/row {i:719}
execute if score @s sack.dark_oak_hanging_sign matches 1.. run function sacks:ui/row {i:720}
execute if score @s sack.jungle_hanging_sign matches 1.. run function sacks:ui/row {i:721}
execute if score @s sack.mangrove_hanging_sign matches 1.. run function sacks:ui/row {i:722}
execute if score @s sack.oak_hanging_sign matches 1.. run function sacks:ui/row {i:723}
execute if score @s sack.pale_oak_hanging_sign matches 1.. run function sacks:ui/row {i:724}
execute if score @s sack.spruce_hanging_sign matches 1.. run function sacks:ui/row {i:725}
execute if score @s sack.warped_hanging_sign matches 1.. run function sacks:ui/row {i:726}
execute if score @s sack.crimson_hyphae matches 1.. run function sacks:ui/row {i:760}
execute if score @s sack.stripped_crimson_hyphae matches 1.. run function sacks:ui/row {i:761}
execute if score @s sack.stripped_warped_hyphae matches 1.. run function sacks:ui/row {i:762}
execute if score @s sack.warped_hyphae matches 1.. run function sacks:ui/row {i:763}
execute if score @s sack.stripped_acacia_log matches 1.. run function sacks:ui/row {i:826}
execute if score @s sack.stripped_birch_log matches 1.. run function sacks:ui/row {i:827}
execute if score @s sack.stripped_cherry_log matches 1.. run function sacks:ui/row {i:828}
execute if score @s sack.stripped_dark_oak_log matches 1.. run function sacks:ui/row {i:829}
execute if score @s sack.stripped_jungle_log matches 1.. run function sacks:ui/row {i:830}
execute if score @s sack.stripped_mangrove_log matches 1.. run function sacks:ui/row {i:831}
execute if score @s sack.stripped_oak_log matches 1.. run function sacks:ui/row {i:832}
execute if score @s sack.stripped_pale_oak_log matches 1.. run function sacks:ui/row {i:833}
execute if score @s sack.stripped_spruce_log matches 1.. run function sacks:ui/row {i:834}
execute if score @s sack.bamboo_mosaic matches 1.. run function sacks:ui/row {i:846}
execute if score @s sack.bamboo_mosaic_slab matches 1.. run function sacks:ui/row {i:847}
execute if score @s sack.bamboo_mosaic_stairs matches 1.. run function sacks:ui/row {i:848}
execute if score @s sack.mushroom_stem matches 1.. run function sacks:ui/row {i:868}
execute if score @s sack.acacia_planks matches 1.. run function sacks:ui/row {i:969}
execute if score @s sack.bamboo_planks matches 1.. run function sacks:ui/row {i:970}
execute if score @s sack.birch_planks matches 1.. run function sacks:ui/row {i:971}
execute if score @s sack.cherry_planks matches 1.. run function sacks:ui/row {i:972}
execute if score @s sack.crimson_planks matches 1.. run function sacks:ui/row {i:973}
execute if score @s sack.dark_oak_planks matches 1.. run function sacks:ui/row {i:974}
execute if score @s sack.jungle_planks matches 1.. run function sacks:ui/row {i:975}
execute if score @s sack.mangrove_planks matches 1.. run function sacks:ui/row {i:976}
execute if score @s sack.oak_planks matches 1.. run function sacks:ui/row {i:977}
execute if score @s sack.pale_oak_planks matches 1.. run function sacks:ui/row {i:978}
execute if score @s sack.spruce_planks matches 1.. run function sacks:ui/row {i:979}
execute if score @s sack.warped_planks matches 1.. run function sacks:ui/row {i:980}
execute if score @s sack.poplar_boat matches 1.. run function sacks:ui/row {i:1021}
execute if score @s sack.poplar_button matches 1.. run function sacks:ui/row {i:1022}
execute if score @s sack.poplar_chest_boat matches 1.. run function sacks:ui/row {i:1023}
execute if score @s sack.poplar_door matches 1.. run function sacks:ui/row {i:1024}
execute if score @s sack.poplar_fence matches 1.. run function sacks:ui/row {i:1025}
execute if score @s sack.poplar_fence_gate matches 1.. run function sacks:ui/row {i:1026}
execute if score @s sack.poplar_hanging_sign matches 1.. run function sacks:ui/row {i:1027}
execute if score @s sack.poplar_log matches 1.. run function sacks:ui/row {i:1031}
execute if score @s sack.stripped_poplar_log matches 1.. run function sacks:ui/row {i:1032}
execute if score @s sack.poplar_planks matches 1.. run function sacks:ui/row {i:1033}
execute if score @s sack.poplar_pressure_plate matches 1.. run function sacks:ui/row {i:1034}
execute if score @s sack.poplar_shelf matches 1.. run function sacks:ui/row {i:1036}
execute if score @s sack.poplar_sign matches 1.. run function sacks:ui/row {i:1037}
execute if score @s sack.poplar_slab matches 1.. run function sacks:ui/row {i:1038}
execute if score @s sack.poplar_stairs matches 1.. run function sacks:ui/row {i:1039}
execute if score @s sack.poplar_trapdoor matches 1.. run function sacks:ui/row {i:1040}
execute if score @s sack.poplar_wood matches 1.. run function sacks:ui/row {i:1041}
execute if score @s sack.stripped_poplar_wood matches 1.. run function sacks:ui/row {i:1042}
execute if score @s sack.acacia_pressure_plate matches 1.. run function sacks:ui/row {i:1050}
execute if score @s sack.bamboo_pressure_plate matches 1.. run function sacks:ui/row {i:1051}
execute if score @s sack.birch_pressure_plate matches 1.. run function sacks:ui/row {i:1052}
execute if score @s sack.cherry_pressure_plate matches 1.. run function sacks:ui/row {i:1053}
execute if score @s sack.crimson_pressure_plate matches 1.. run function sacks:ui/row {i:1054}
execute if score @s sack.dark_oak_pressure_plate matches 1.. run function sacks:ui/row {i:1055}
execute if score @s sack.jungle_pressure_plate matches 1.. run function sacks:ui/row {i:1056}
execute if score @s sack.mangrove_pressure_plate matches 1.. run function sacks:ui/row {i:1057}
execute if score @s sack.oak_pressure_plate matches 1.. run function sacks:ui/row {i:1058}
execute if score @s sack.pale_oak_pressure_plate matches 1.. run function sacks:ui/row {i:1059}
execute if score @s sack.spruce_pressure_plate matches 1.. run function sacks:ui/row {i:1060}
execute if score @s sack.warped_pressure_plate matches 1.. run function sacks:ui/row {i:1061}
execute if score @s sack.bamboo_raft matches 1.. run function sacks:ui/row {i:1089}
execute if score @s sack.acacia_shelf matches 1.. run function sacks:ui/row {i:1139}
execute if score @s sack.bamboo_shelf matches 1.. run function sacks:ui/row {i:1140}
execute if score @s sack.birch_shelf matches 1.. run function sacks:ui/row {i:1141}
execute if score @s sack.cherry_shelf matches 1.. run function sacks:ui/row {i:1142}
execute if score @s sack.crimson_shelf matches 1.. run function sacks:ui/row {i:1143}
execute if score @s sack.dark_oak_shelf matches 1.. run function sacks:ui/row {i:1144}
execute if score @s sack.jungle_shelf matches 1.. run function sacks:ui/row {i:1145}
execute if score @s sack.mangrove_shelf matches 1.. run function sacks:ui/row {i:1146}
execute if score @s sack.oak_shelf matches 1.. run function sacks:ui/row {i:1147}
execute if score @s sack.pale_oak_shelf matches 1.. run function sacks:ui/row {i:1148}
execute if score @s sack.spruce_shelf matches 1.. run function sacks:ui/row {i:1149}
execute if score @s sack.warped_shelf matches 1.. run function sacks:ui/row {i:1150}
execute if score @s sack.acacia_sign matches 1.. run function sacks:ui/row {i:1159}
execute if score @s sack.bamboo_sign matches 1.. run function sacks:ui/row {i:1160}
execute if score @s sack.birch_sign matches 1.. run function sacks:ui/row {i:1161}
execute if score @s sack.cherry_sign matches 1.. run function sacks:ui/row {i:1162}
execute if score @s sack.crimson_sign matches 1.. run function sacks:ui/row {i:1163}
execute if score @s sack.dark_oak_sign matches 1.. run function sacks:ui/row {i:1164}
execute if score @s sack.jungle_sign matches 1.. run function sacks:ui/row {i:1165}
execute if score @s sack.mangrove_sign matches 1.. run function sacks:ui/row {i:1166}
execute if score @s sack.oak_sign matches 1.. run function sacks:ui/row {i:1167}
execute if score @s sack.pale_oak_sign matches 1.. run function sacks:ui/row {i:1168}
execute if score @s sack.spruce_sign matches 1.. run function sacks:ui/row {i:1169}
execute if score @s sack.warped_sign matches 1.. run function sacks:ui/row {i:1170}
execute if score @s sack.acacia_slab matches 1.. run function sacks:ui/row {i:1175}
execute if score @s sack.bamboo_slab matches 1.. run function sacks:ui/row {i:1176}
execute if score @s sack.birch_slab matches 1.. run function sacks:ui/row {i:1177}
execute if score @s sack.cherry_slab matches 1.. run function sacks:ui/row {i:1178}
execute if score @s sack.crimson_slab matches 1.. run function sacks:ui/row {i:1179}
execute if score @s sack.dark_oak_slab matches 1.. run function sacks:ui/row {i:1180}
execute if score @s sack.jungle_slab matches 1.. run function sacks:ui/row {i:1181}
execute if score @s sack.mangrove_slab matches 1.. run function sacks:ui/row {i:1182}
execute if score @s sack.oak_slab matches 1.. run function sacks:ui/row {i:1183}
execute if score @s sack.pale_oak_slab matches 1.. run function sacks:ui/row {i:1184}
execute if score @s sack.spruce_slab matches 1.. run function sacks:ui/row {i:1185}
execute if score @s sack.warped_slab matches 1.. run function sacks:ui/row {i:1186}
execute if score @s sack.acacia_stairs matches 1.. run function sacks:ui/row {i:1250}
execute if score @s sack.bamboo_stairs matches 1.. run function sacks:ui/row {i:1251}
execute if score @s sack.birch_stairs matches 1.. run function sacks:ui/row {i:1252}
execute if score @s sack.cherry_stairs matches 1.. run function sacks:ui/row {i:1253}
execute if score @s sack.crimson_stairs matches 1.. run function sacks:ui/row {i:1254}
execute if score @s sack.dark_oak_stairs matches 1.. run function sacks:ui/row {i:1255}
execute if score @s sack.jungle_stairs matches 1.. run function sacks:ui/row {i:1256}
execute if score @s sack.mangrove_stairs matches 1.. run function sacks:ui/row {i:1257}
execute if score @s sack.oak_stairs matches 1.. run function sacks:ui/row {i:1258}
execute if score @s sack.pale_oak_stairs matches 1.. run function sacks:ui/row {i:1259}
execute if score @s sack.spruce_stairs matches 1.. run function sacks:ui/row {i:1260}
execute if score @s sack.warped_stairs matches 1.. run function sacks:ui/row {i:1261}
execute if score @s sack.stripped_crimson_stem matches 1.. run function sacks:ui/row {i:1262}
execute if score @s sack.stripped_warped_stem matches 1.. run function sacks:ui/row {i:1263}
execute if score @s sack.acacia_trapdoor matches 1.. run function sacks:ui/row {i:1327}
execute if score @s sack.bamboo_trapdoor matches 1.. run function sacks:ui/row {i:1328}
execute if score @s sack.birch_trapdoor matches 1.. run function sacks:ui/row {i:1329}
execute if score @s sack.cherry_trapdoor matches 1.. run function sacks:ui/row {i:1330}
execute if score @s sack.crimson_trapdoor matches 1.. run function sacks:ui/row {i:1331}
execute if score @s sack.dark_oak_trapdoor matches 1.. run function sacks:ui/row {i:1332}
execute if score @s sack.jungle_trapdoor matches 1.. run function sacks:ui/row {i:1333}
execute if score @s sack.mangrove_trapdoor matches 1.. run function sacks:ui/row {i:1334}
execute if score @s sack.oak_trapdoor matches 1.. run function sacks:ui/row {i:1335}
execute if score @s sack.pale_oak_trapdoor matches 1.. run function sacks:ui/row {i:1336}
execute if score @s sack.spruce_trapdoor matches 1.. run function sacks:ui/row {i:1337}
execute if score @s sack.warped_trapdoor matches 1.. run function sacks:ui/row {i:1338}
execute if score @s sack.acacia_wood matches 1.. run function sacks:ui/row {i:1454}
execute if score @s sack.birch_wood matches 1.. run function sacks:ui/row {i:1455}
execute if score @s sack.cherry_wood matches 1.. run function sacks:ui/row {i:1456}
execute if score @s sack.dark_oak_wood matches 1.. run function sacks:ui/row {i:1457}
execute if score @s sack.jungle_wood matches 1.. run function sacks:ui/row {i:1458}
execute if score @s sack.mangrove_wood matches 1.. run function sacks:ui/row {i:1459}
execute if score @s sack.oak_wood matches 1.. run function sacks:ui/row {i:1460}
execute if score @s sack.pale_oak_wood matches 1.. run function sacks:ui/row {i:1461}
execute if score @s sack.spruce_wood matches 1.. run function sacks:ui/row {i:1462}
execute if score @s sack.stripped_acacia_wood matches 1.. run function sacks:ui/row {i:1463}
execute if score @s sack.stripped_birch_wood matches 1.. run function sacks:ui/row {i:1464}
execute if score @s sack.stripped_cherry_wood matches 1.. run function sacks:ui/row {i:1465}
execute if score @s sack.stripped_dark_oak_wood matches 1.. run function sacks:ui/row {i:1466}
execute if score @s sack.stripped_jungle_wood matches 1.. run function sacks:ui/row {i:1467}
execute if score @s sack.stripped_mangrove_wood matches 1.. run function sacks:ui/row {i:1468}
execute if score @s sack.stripped_oak_wood matches 1.. run function sacks:ui/row {i:1469}
execute if score @s sack.stripped_pale_oak_wood matches 1.. run function sacks:ui/row {i:1470}
execute if score @s sack.stripped_spruce_wood matches 1.. run function sacks:ui/row {i:1471}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Vault","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 4"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
