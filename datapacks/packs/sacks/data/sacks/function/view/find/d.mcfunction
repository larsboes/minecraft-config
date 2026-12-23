# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: D","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.acacia_door matches 1.. run function sacks:ui/row {i:547}
execute if score @s sack.acacia_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ancient_debris matches 1.. run function sacks:ui/row {i:114}
execute if score @s sack.ancient_debris matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_door matches 1.. run function sacks:ui/row {i:548}
execute if score @s sack.bamboo_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.big_dripleaf matches 1.. run function sacks:ui/row {i:168}
execute if score @s sack.big_dripleaf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_door matches 1.. run function sacks:ui/row {i:549}
execute if score @s sack.birch_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_dye matches 1.. run function sacks:ui/row {i:567}
execute if score @s sack.black_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_block matches 1.. run function sacks:ui/row {i:529}
execute if score @s sack.diamond_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_dye matches 1.. run function sacks:ui/row {i:568}
execute if score @s sack.blue_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_dye matches 1.. run function sacks:ui/row {i:569}
execute if score @s sack.brown_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_door matches 1.. run function sacks:ui/row {i:550}
execute if score @s sack.cherry_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_deepslate matches 1.. run function sacks:ui/row {i:311}
execute if score @s sack.chiseled_deepslate matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.copper_door matches 1.. run function sacks:ui/row {i:433}
execute if score @s sack.copper_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_deepslate_bricks matches 1.. run function sacks:ui/row {i:451}
execute if score @s sack.cracked_deepslate_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_deepslate_tiles matches 1.. run function sacks:ui/row {i:452}
execute if score @s sack.cracked_deepslate_tiles matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_door matches 1.. run function sacks:ui/row {i:551}
execute if score @s sack.crimson_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_dye matches 1.. run function sacks:ui/row {i:570}
execute if score @s sack.cyan_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.damaged_anvil matches 1.. run function sacks:ui/row {i:485}
execute if score @s sack.damaged_anvil matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dandelion matches 1.. run function sacks:ui/row {i:486}
execute if score @s sack.dandelion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.danger_pottery_sherd matches 1.. run function sacks:ui/row {i:487}
execute if score @s sack.danger_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.dark_prismarine matches 1.. run function sacks:ui/row {i:488}
execute if score @s sack.dark_prismarine matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_prismarine_slab matches 1.. run function sacks:ui/row {i:489}
execute if score @s sack.dark_prismarine_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_prismarine_stairs matches 1.. run function sacks:ui/row {i:490}
execute if score @s sack.dark_prismarine_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.daylight_detector matches 1.. run function sacks:ui/row {i:491}
execute if score @s sack.daylight_detector matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.dead_bush matches 1.. run function sacks:ui/row {i:498}
execute if score @s sack.dead_bush matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.decorated_pot matches 1.. run function sacks:ui/row {i:508}
execute if score @s sack.decorated_pot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate matches 1.. run function sacks:ui/row {i:3}
execute if score @s sack.deepslate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_brick_slab matches 1.. run function sacks:ui/row {i:509}
execute if score @s sack.deepslate_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_brick_stairs matches 1.. run function sacks:ui/row {i:510}
execute if score @s sack.deepslate_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_brick_wall matches 1.. run function sacks:ui/row {i:511}
execute if score @s sack.deepslate_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_bricks matches 1.. run function sacks:ui/row {i:512}
execute if score @s sack.deepslate_bricks matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.deepslate_tile_slab matches 1.. run function sacks:ui/row {i:521}
execute if score @s sack.deepslate_tile_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_tile_stairs matches 1.. run function sacks:ui/row {i:522}
execute if score @s sack.deepslate_tile_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_tile_wall matches 1.. run function sacks:ui/row {i:523}
execute if score @s sack.deepslate_tile_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_tiles matches 1.. run function sacks:ui/row {i:524}
execute if score @s sack.deepslate_tiles matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.desert_pyramid_map matches 1.. run function sacks:ui/row {i:525}
execute if score @s sack.desert_pyramid_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.desert_village_map matches 1.. run function sacks:ui/row {i:526}
execute if score @s sack.desert_village_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.detector_rail matches 1.. run function sacks:ui/row {i:527}
execute if score @s sack.detector_rail matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond matches 1.. run function sacks:ui/row {i:21}
execute if score @s sack.diamond matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_axe matches 1.. run function sacks:ui/row {i:528}
execute if score @s sack.diamond_axe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_boots matches 1.. run function sacks:ui/row {i:530}
execute if score @s sack.diamond_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_chestplate matches 1.. run function sacks:ui/row {i:531}
execute if score @s sack.diamond_chestplate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_helmet matches 1.. run function sacks:ui/row {i:532}
execute if score @s sack.diamond_helmet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_hoe matches 1.. run function sacks:ui/row {i:533}
execute if score @s sack.diamond_hoe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_horse_armor matches 1.. run function sacks:ui/row {i:534}
execute if score @s sack.diamond_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_leggings matches 1.. run function sacks:ui/row {i:535}
execute if score @s sack.diamond_leggings matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_nautilus_armor matches 1.. run function sacks:ui/row {i:536}
execute if score @s sack.diamond_nautilus_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_ore matches 1.. run function sacks:ui/row {i:537}
execute if score @s sack.diamond_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_pickaxe matches 1.. run function sacks:ui/row {i:538}
execute if score @s sack.diamond_pickaxe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_shovel matches 1.. run function sacks:ui/row {i:539}
execute if score @s sack.diamond_shovel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_spear matches 1.. run function sacks:ui/row {i:540}
execute if score @s sack.diamond_spear matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_sword matches 1.. run function sacks:ui/row {i:541}
execute if score @s sack.diamond_sword matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diorite matches 1.. run function sacks:ui/row {i:5}
execute if score @s sack.diorite matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diorite_slab matches 1.. run function sacks:ui/row {i:542}
execute if score @s sack.diorite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diorite_stairs matches 1.. run function sacks:ui/row {i:543}
execute if score @s sack.diorite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diorite_wall matches 1.. run function sacks:ui/row {i:544}
execute if score @s sack.diorite_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dirt matches 1.. run function sacks:ui/row {i:33}
execute if score @s sack.dirt matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.disc_fragment_5 matches 1.. run function sacks:ui/row {i:545}
execute if score @s sack.disc_fragment_5 matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dispenser matches 1.. run function sacks:ui/row {i:546}
execute if score @s sack.dispenser matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dragon_egg matches 1.. run function sacks:ui/row {i:560}
execute if score @s sack.dragon_egg matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dragon_head matches 1.. run function sacks:ui/row {i:561}
execute if score @s sack.dragon_head matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dragon_breath matches 1.. run function sacks:ui/row {i:559}
execute if score @s sack.dragon_breath matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dried_ghast matches 1.. run function sacks:ui/row {i:562}
execute if score @s sack.dried_ghast matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dried_kelp matches 1.. run function sacks:ui/row {i:563}
execute if score @s sack.dried_kelp matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dried_kelp_block matches 1.. run function sacks:ui/row {i:564}
execute if score @s sack.dried_kelp_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dripstone_block matches 1.. run function sacks:ui/row {i:9}
execute if score @s sack.dripstone_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dropper matches 1.. run function sacks:ui/row {i:565}
execute if score @s sack.dropper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_door matches 1.. run function sacks:ui/row {i:608}
execute if score @s sack.exposed_copper_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glowstone_dust matches 1.. run function sacks:ui/row {i:100}
execute if score @s sack.glowstone_dust matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_dandelion matches 1.. run function sacks:ui/row {i:704}
execute if score @s sack.golden_dandelion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_dye matches 1.. run function sacks:ui/row {i:571}
execute if score @s sack.gray_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_dye matches 1.. run function sacks:ui/row {i:572}
execute if score @s sack.green_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_deepslate matches 1.. run function sacks:ui/row {i:779}
execute if score @s sack.infested_deepslate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_door matches 1.. run function sacks:ui/row {i:789}
execute if score @s sack.iron_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_door matches 1.. run function sacks:ui/row {i:553}
execute if score @s sack.jungle_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_dye matches 1.. run function sacks:ui/row {i:573}
execute if score @s sack.light_blue_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_dye matches 1.. run function sacks:ui/row {i:574}
execute if score @s sack.light_gray_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_dye matches 1.. run function sacks:ui/row {i:575}
execute if score @s sack.lime_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_dye matches 1.. run function sacks:ui/row {i:576}
execute if score @s sack.magenta_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_door matches 1.. run function sacks:ui/row {i:554}
execute if score @s sack.mangrove_door matches 1.. run scoreboard players add #n sacks.calc 1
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
execute if score @s sack.oak_door matches 1.. run function sacks:ui/row {i:555}
execute if score @s sack.oak_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_dye matches 1.. run function sacks:ui/row {i:577}
execute if score @s sack.orange_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxeye_daisy matches 1.. run function sacks:ui/row {i:948}
execute if score @s sack.oxeye_daisy matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_door matches 1.. run function sacks:ui/row {i:955}
execute if score @s sack.oxidized_copper_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_door matches 1.. run function sacks:ui/row {i:556}
execute if score @s sack.pale_oak_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_dye matches 1.. run function sacks:ui/row {i:578}
execute if score @s sack.pink_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pointed_dripstone matches 1.. run function sacks:ui/row {i:999}
execute if score @s sack.pointed_dripstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_deepslate matches 1.. run function sacks:ui/row {i:1026}
execute if score @s sack.polished_deepslate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_deepslate_slab matches 1.. run function sacks:ui/row {i:1027}
execute if score @s sack.polished_deepslate_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_deepslate_stairs matches 1.. run function sacks:ui/row {i:1028}
execute if score @s sack.polished_deepslate_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_deepslate_wall matches 1.. run function sacks:ui/row {i:1029}
execute if score @s sack.polished_deepslate_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_diorite matches 1.. run function sacks:ui/row {i:1030}
execute if score @s sack.polished_diorite matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_diorite_slab matches 1.. run function sacks:ui/row {i:1031}
execute if score @s sack.polished_diorite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_diorite_stairs matches 1.. run function sacks:ui/row {i:1032}
execute if score @s sack.polished_diorite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_door matches 1.. run function sacks:ui/row {i:1047}
execute if score @s sack.poplar_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_dye matches 1.. run function sacks:ui/row {i:579}
execute if score @s sack.purple_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_dye matches 1.. run function sacks:ui/row {i:580}
execute if score @s sack.red_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.rooted_dirt matches 1.. run function sacks:ui/row {i:35}
execute if score @s sack.rooted_dirt matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.short_dry_grass matches 1.. run function sacks:ui/row {i:1176}
execute if score @s sack.short_dry_grass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.small_dripleaf matches 1.. run function sacks:ui/row {i:1212}
execute if score @s sack.small_dripleaf matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_door matches 1.. run function sacks:ui/row {i:557}
execute if score @s sack.spruce_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_dark_oak_log matches 1.. run function sacks:ui/row {i:839}
execute if score @s sack.stripped_dark_oak_log matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_dark_oak_wood matches 1.. run function sacks:ui/row {i:1493}
execute if score @s sack.stripped_dark_oak_wood matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tall_dry_grass matches 1.. run function sacks:ui/row {i:1326}
execute if score @s sack.tall_dry_grass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_door matches 1.. run function sacks:ui/row {i:558}
execute if score @s sack.warped_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_door matches 1.. run function sacks:ui/row {i:1403}
execute if score @s sack.waxed_copper_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_door matches 1.. run function sacks:ui/row {i:1417}
execute if score @s sack.waxed_exposed_copper_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_door matches 1.. run function sacks:ui/row {i:1433}
execute if score @s sack.waxed_oxidized_copper_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_door matches 1.. run function sacks:ui/row {i:1448}
execute if score @s sack.waxed_weathered_copper_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_door matches 1.. run function sacks:ui/row {i:1464}
execute if score @s sack.weathered_copper_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_dye matches 1.. run function sacks:ui/row {i:581}
execute if score @s sack.white_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_dye matches 1.. run function sacks:ui/row {i:582}
execute if score @s sack.yellow_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with D.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
