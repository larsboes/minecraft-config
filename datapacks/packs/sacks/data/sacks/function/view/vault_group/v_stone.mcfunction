# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 63
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"block/polished_andesite"},{"text":" Stone","color":"gray"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players set #pt sacks.calc 0
scoreboard players operation #pt sacks.calc += @s sack.amethyst_block
scoreboard players operation #pt sacks.calc += @s sack.andesite_slab
scoreboard players operation #pt sacks.calc += @s sack.andesite_stairs
scoreboard players operation #pt sacks.calc += @s sack.andesite_wall
scoreboard players operation #pt sacks.calc += @s sack.blackstone_slab
scoreboard players operation #pt sacks.calc += @s sack.blackstone_stairs
scoreboard players operation #pt sacks.calc += @s sack.blackstone_wall
scoreboard players operation #pt sacks.calc += @s sack.calcite_pillar
scoreboard players operation #pt sacks.calc += @s sack.calcite_slab
scoreboard players operation #pt sacks.calc += @s sack.calcite_stairs
scoreboard players operation #pt sacks.calc += @s sack.calcite_wall
scoreboard players operation #pt sacks.calc += @s sack.cinnabar
scoreboard players operation #pt sacks.calc += @s sack.cinnabar_slab
scoreboard players operation #pt sacks.calc += @s sack.cinnabar_stairs
scoreboard players operation #pt sacks.calc += @s sack.cinnabar_wall
scoreboard players operation #pt sacks.calc += @s sack.clay
scoreboard players operation #pt sacks.calc += @s sack.coal_block
scoreboard players operation #pt sacks.calc += @s sack.coal_ore
scoreboard players operation #pt sacks.calc += @s sack.cobbled_deepslate_slab
scoreboard players operation #pt sacks.calc += @s sack.cobbled_deepslate_stairs
scoreboard players operation #pt sacks.calc += @s sack.cobbled_deepslate_wall
scoreboard players operation #pt sacks.calc += @s sack.cobblestone_slab
scoreboard players operation #pt sacks.calc += @s sack.cobblestone_stairs
scoreboard players operation #pt sacks.calc += @s sack.cobblestone_wall
scoreboard players operation #pt sacks.calc += @s sack.copper_axe
scoreboard players operation #pt sacks.calc += @s sack.copper_bars
scoreboard players operation #pt sacks.calc += @s sack.copper_block
scoreboard players operation #pt sacks.calc += @s sack.copper_boots
scoreboard players operation #pt sacks.calc += @s sack.copper_bulb
scoreboard players operation #pt sacks.calc += @s sack.copper_chain
scoreboard players operation #pt sacks.calc += @s sack.copper_chest
scoreboard players operation #pt sacks.calc += @s sack.copper_chestplate
scoreboard players operation #pt sacks.calc += @s sack.copper_door
scoreboard players operation #pt sacks.calc += @s sack.copper_golem_statue
scoreboard players operation #pt sacks.calc += @s sack.copper_grate
scoreboard players operation #pt sacks.calc += @s sack.copper_helmet
scoreboard players operation #pt sacks.calc += @s sack.copper_hoe
scoreboard players operation #pt sacks.calc += @s sack.copper_horse_armor
scoreboard players operation #pt sacks.calc += @s sack.copper_lantern
scoreboard players operation #pt sacks.calc += @s sack.copper_leggings
scoreboard players operation #pt sacks.calc += @s sack.copper_nautilus_armor
scoreboard players operation #pt sacks.calc += @s sack.copper_nugget
scoreboard players operation #pt sacks.calc += @s sack.copper_ore
scoreboard players operation #pt sacks.calc += @s sack.copper_pickaxe
scoreboard players operation #pt sacks.calc += @s sack.copper_shovel
scoreboard players operation #pt sacks.calc += @s sack.copper_spear
scoreboard players operation #pt sacks.calc += @s sack.copper_sword
scoreboard players operation #pt sacks.calc += @s sack.copper_torch
scoreboard players operation #pt sacks.calc += @s sack.copper_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.cut_copper
scoreboard players operation #pt sacks.calc += @s sack.cut_copper_slab
scoreboard players operation #pt sacks.calc += @s sack.cut_copper_stairs
scoreboard players operation #pt sacks.calc += @s sack.cut_red_sandstone
scoreboard players operation #pt sacks.calc += @s sack.cut_red_sandstone_slab
scoreboard players operation #pt sacks.calc += @s sack.cut_sandstone
scoreboard players operation #pt sacks.calc += @s sack.cut_sandstone_slab
scoreboard players operation #pt sacks.calc += @s sack.dark_prismarine
scoreboard players operation #pt sacks.calc += @s sack.dark_prismarine_slab
scoreboard players operation #pt sacks.calc += @s sack.dark_prismarine_stairs
scoreboard players operation #pt sacks.calc += @s sack.deepslate_coal_ore
scoreboard players operation #pt sacks.calc += @s sack.deepslate_copper_ore
scoreboard players operation #pt sacks.calc += @s sack.deepslate_diamond_ore
scoreboard players operation #pt sacks.calc += @s sack.deepslate_emerald_ore
scoreboard players operation #pt sacks.calc += @s sack.deepslate_gold_ore
scoreboard players operation #pt sacks.calc += @s sack.deepslate_iron_ore
scoreboard players operation #pt sacks.calc += @s sack.deepslate_lapis_ore
scoreboard players operation #pt sacks.calc += @s sack.deepslate_redstone_ore
scoreboard players operation #pt sacks.calc += @s sack.diamond_block
scoreboard players operation #pt sacks.calc += @s sack.diamond_ore
scoreboard players operation #pt sacks.calc += @s sack.diorite_slab
scoreboard players operation #pt sacks.calc += @s sack.diorite_stairs
scoreboard players operation #pt sacks.calc += @s sack.diorite_wall
scoreboard players operation #pt sacks.calc += @s sack.emerald_block
scoreboard players operation #pt sacks.calc += @s sack.emerald_ore
scoreboard players operation #pt sacks.calc += @s sack.exposed_chiseled_copper
scoreboard players operation #pt sacks.calc += @s sack.exposed_copper
scoreboard players operation #pt sacks.calc += @s sack.exposed_copper_bars
scoreboard players operation #pt sacks.calc += @s sack.exposed_copper_bulb
scoreboard players operation #pt sacks.calc += @s sack.exposed_copper_chain
scoreboard players operation #pt sacks.calc += @s sack.exposed_copper_chest
scoreboard players operation #pt sacks.calc += @s sack.exposed_copper_door
scoreboard players operation #pt sacks.calc += @s sack.exposed_copper_golem_statue
scoreboard players operation #pt sacks.calc += @s sack.exposed_copper_grate
scoreboard players operation #pt sacks.calc += @s sack.exposed_copper_lantern
scoreboard players operation #pt sacks.calc += @s sack.exposed_copper_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.exposed_cut_copper
scoreboard players operation #pt sacks.calc += @s sack.exposed_cut_copper_slab
scoreboard players operation #pt sacks.calc += @s sack.exposed_cut_copper_stairs
scoreboard players operation #pt sacks.calc += @s sack.gilded_blackstone
scoreboard players operation #pt sacks.calc += @s sack.glowstone
scoreboard players operation #pt sacks.calc += @s sack.gold_block
scoreboard players operation #pt sacks.calc += @s sack.gold_ore
scoreboard players operation #pt sacks.calc += @s sack.granite_slab
scoreboard players operation #pt sacks.calc += @s sack.granite_stairs
scoreboard players operation #pt sacks.calc += @s sack.granite_wall
scoreboard players operation #pt sacks.calc += @s sack.grindstone
scoreboard players operation #pt sacks.calc += @s sack.blue_ice
scoreboard players operation #pt sacks.calc += @s sack.ice
scoreboard players operation #pt sacks.calc += @s sack.infested_cobblestone
scoreboard players operation #pt sacks.calc += @s sack.infested_deepslate
scoreboard players operation #pt sacks.calc += @s sack.infested_stone
scoreboard players operation #pt sacks.calc += @s sack.iron_block
scoreboard players operation #pt sacks.calc += @s sack.iron_ore
scoreboard players operation #pt sacks.calc += @s sack.lapis_block
scoreboard players operation #pt sacks.calc += @s sack.lapis_ore
scoreboard players operation #pt sacks.calc += @s sack.lodestone
scoreboard players operation #pt sacks.calc += @s sack.magma_block
scoreboard players operation #pt sacks.calc += @s sack.mossy_cobblestone
scoreboard players operation #pt sacks.calc += @s sack.mossy_cobblestone_slab
scoreboard players operation #pt sacks.calc += @s sack.mossy_cobblestone_stairs
scoreboard players operation #pt sacks.calc += @s sack.mossy_cobblestone_wall
scoreboard players operation #pt sacks.calc += @s sack.muddy_mangrove_roots
scoreboard players operation #pt sacks.calc += @s sack.nether_gold_ore
scoreboard players operation #pt sacks.calc += @s sack.nether_quartz_ore
scoreboard players operation #pt sacks.calc += @s sack.netherite_block
scoreboard players operation #pt sacks.calc += @s sack.oxidized_chiseled_copper
scoreboard players operation #pt sacks.calc += @s sack.oxidized_copper
scoreboard players operation #pt sacks.calc += @s sack.oxidized_copper_bars
scoreboard players operation #pt sacks.calc += @s sack.oxidized_copper_bulb
scoreboard players operation #pt sacks.calc += @s sack.oxidized_copper_chain
scoreboard players operation #pt sacks.calc += @s sack.oxidized_copper_chest
scoreboard players operation #pt sacks.calc += @s sack.oxidized_copper_door
scoreboard players operation #pt sacks.calc += @s sack.oxidized_copper_golem_statue
scoreboard players operation #pt sacks.calc += @s sack.oxidized_copper_grate
scoreboard players operation #pt sacks.calc += @s sack.oxidized_copper_lantern
scoreboard players operation #pt sacks.calc += @s sack.oxidized_copper_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.oxidized_cut_copper
scoreboard players operation #pt sacks.calc += @s sack.oxidized_cut_copper_slab
scoreboard players operation #pt sacks.calc += @s sack.oxidized_cut_copper_stairs
scoreboard players operation #pt sacks.calc += @s sack.packed_ice
scoreboard players operation #pt sacks.calc += @s sack.packed_mud
scoreboard players operation #pt sacks.calc += @s sack.pointed_dripstone
scoreboard players operation #pt sacks.calc += @s sack.polished_andesite
scoreboard players operation #pt sacks.calc += @s sack.polished_andesite_slab
scoreboard players operation #pt sacks.calc += @s sack.polished_andesite_stairs
scoreboard players operation #pt sacks.calc += @s sack.polished_basalt
scoreboard players operation #pt sacks.calc += @s sack.polished_blackstone
scoreboard players operation #pt sacks.calc += @s sack.polished_blackstone_button
scoreboard players operation #pt sacks.calc += @s sack.polished_blackstone_pressure_plate
scoreboard players operation #pt sacks.calc += @s sack.polished_blackstone_slab
scoreboard players operation #pt sacks.calc += @s sack.polished_blackstone_stairs
scoreboard players operation #pt sacks.calc += @s sack.polished_blackstone_wall
scoreboard players operation #pt sacks.calc += @s sack.polished_calcite
scoreboard players operation #pt sacks.calc += @s sack.polished_calcite_slab
scoreboard players operation #pt sacks.calc += @s sack.polished_calcite_stairs
scoreboard players operation #pt sacks.calc += @s sack.polished_calcite_wall
scoreboard players operation #pt sacks.calc += @s sack.polished_cinnabar
scoreboard players operation #pt sacks.calc += @s sack.polished_cinnabar_slab
scoreboard players operation #pt sacks.calc += @s sack.polished_cinnabar_stairs
scoreboard players operation #pt sacks.calc += @s sack.polished_cinnabar_wall
scoreboard players operation #pt sacks.calc += @s sack.polished_deepslate
scoreboard players operation #pt sacks.calc += @s sack.polished_deepslate_slab
scoreboard players operation #pt sacks.calc += @s sack.polished_deepslate_stairs
scoreboard players operation #pt sacks.calc += @s sack.polished_deepslate_wall
scoreboard players operation #pt sacks.calc += @s sack.polished_diorite
scoreboard players operation #pt sacks.calc += @s sack.polished_diorite_slab
scoreboard players operation #pt sacks.calc += @s sack.polished_diorite_stairs
scoreboard players operation #pt sacks.calc += @s sack.polished_granite
scoreboard players operation #pt sacks.calc += @s sack.polished_granite_slab
scoreboard players operation #pt sacks.calc += @s sack.polished_granite_stairs
scoreboard players operation #pt sacks.calc += @s sack.polished_sulfur
scoreboard players operation #pt sacks.calc += @s sack.polished_sulfur_slab
scoreboard players operation #pt sacks.calc += @s sack.polished_sulfur_stairs
scoreboard players operation #pt sacks.calc += @s sack.polished_sulfur_wall
scoreboard players operation #pt sacks.calc += @s sack.polished_tuff
scoreboard players operation #pt sacks.calc += @s sack.polished_tuff_slab
scoreboard players operation #pt sacks.calc += @s sack.polished_tuff_stairs
scoreboard players operation #pt sacks.calc += @s sack.polished_tuff_wall
scoreboard players operation #pt sacks.calc += @s sack.prismarine
scoreboard players operation #pt sacks.calc += @s sack.prismarine_crystals
scoreboard players operation #pt sacks.calc += @s sack.prismarine_shard
scoreboard players operation #pt sacks.calc += @s sack.prismarine_slab
scoreboard players operation #pt sacks.calc += @s sack.prismarine_stairs
scoreboard players operation #pt sacks.calc += @s sack.prismarine_wall
scoreboard players operation #pt sacks.calc += @s sack.purpur_block
scoreboard players operation #pt sacks.calc += @s sack.purpur_pillar
scoreboard players operation #pt sacks.calc += @s sack.purpur_slab
scoreboard players operation #pt sacks.calc += @s sack.purpur_stairs
scoreboard players operation #pt sacks.calc += @s sack.quartz_block
scoreboard players operation #pt sacks.calc += @s sack.quartz_pillar
scoreboard players operation #pt sacks.calc += @s sack.quartz_slab
scoreboard players operation #pt sacks.calc += @s sack.quartz_stairs
scoreboard players operation #pt sacks.calc += @s sack.raw_copper_block
scoreboard players operation #pt sacks.calc += @s sack.raw_gold_block
scoreboard players operation #pt sacks.calc += @s sack.raw_iron_block
scoreboard players operation #pt sacks.calc += @s sack.redstone_block
scoreboard players operation #pt sacks.calc += @s sack.redstone_lamp
scoreboard players operation #pt sacks.calc += @s sack.redstone_ore
scoreboard players operation #pt sacks.calc += @s sack.redstone_torch
scoreboard players operation #pt sacks.calc += @s sack.resin_block
scoreboard players operation #pt sacks.calc += @s sack.resin_clump
scoreboard players operation #pt sacks.calc += @s sack.red_sandstone_slab
scoreboard players operation #pt sacks.calc += @s sack.sandstone_slab
scoreboard players operation #pt sacks.calc += @s sack.red_sandstone_stairs
scoreboard players operation #pt sacks.calc += @s sack.sandstone_stairs
scoreboard players operation #pt sacks.calc += @s sack.red_sandstone_wall
scoreboard players operation #pt sacks.calc += @s sack.sandstone_wall
scoreboard players operation #pt sacks.calc += @s sack.smooth_basalt
scoreboard players operation #pt sacks.calc += @s sack.smooth_quartz
scoreboard players operation #pt sacks.calc += @s sack.smooth_quartz_slab
scoreboard players operation #pt sacks.calc += @s sack.smooth_quartz_stairs
scoreboard players operation #pt sacks.calc += @s sack.smooth_red_sandstone
scoreboard players operation #pt sacks.calc += @s sack.smooth_red_sandstone_slab
scoreboard players operation #pt sacks.calc += @s sack.smooth_red_sandstone_stairs
scoreboard players operation #pt sacks.calc += @s sack.smooth_sandstone
scoreboard players operation #pt sacks.calc += @s sack.smooth_sandstone_slab
scoreboard players operation #pt sacks.calc += @s sack.smooth_sandstone_stairs
scoreboard players operation #pt sacks.calc += @s sack.smooth_stone_slab
scoreboard players operation #pt sacks.calc += @s sack.snow_block
scoreboard players operation #pt sacks.calc += @s sack.stone_axe
scoreboard players operation #pt sacks.calc += @s sack.stone_button
scoreboard players operation #pt sacks.calc += @s sack.stone_hoe
scoreboard players operation #pt sacks.calc += @s sack.stone_pickaxe
scoreboard players operation #pt sacks.calc += @s sack.stone_pressure_plate
scoreboard players operation #pt sacks.calc += @s sack.stone_shovel
scoreboard players operation #pt sacks.calc += @s sack.stone_slab
scoreboard players operation #pt sacks.calc += @s sack.stone_spear
scoreboard players operation #pt sacks.calc += @s sack.stone_stairs
scoreboard players operation #pt sacks.calc += @s sack.stone_sword
scoreboard players operation #pt sacks.calc += @s sack.stonecutter
scoreboard players operation #pt sacks.calc += @s sack.tuff_slab
scoreboard players operation #pt sacks.calc += @s sack.tuff_stairs
scoreboard players operation #pt sacks.calc += @s sack.tuff_wall
scoreboard players operation #pt sacks.calc += @s sack.waxed_chiseled_copper
scoreboard players operation #pt sacks.calc += @s sack.waxed_copper_bars
scoreboard players operation #pt sacks.calc += @s sack.waxed_copper_block
scoreboard players operation #pt sacks.calc += @s sack.waxed_copper_bulb
scoreboard players operation #pt sacks.calc += @s sack.waxed_copper_chain
scoreboard players operation #pt sacks.calc += @s sack.waxed_copper_chest
scoreboard players operation #pt sacks.calc += @s sack.waxed_copper_door
scoreboard players operation #pt sacks.calc += @s sack.waxed_copper_golem_statue
scoreboard players operation #pt sacks.calc += @s sack.waxed_copper_grate
scoreboard players operation #pt sacks.calc += @s sack.waxed_copper_lantern
scoreboard players operation #pt sacks.calc += @s sack.waxed_copper_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.waxed_cut_copper
scoreboard players operation #pt sacks.calc += @s sack.waxed_cut_copper_slab
scoreboard players operation #pt sacks.calc += @s sack.waxed_cut_copper_stairs
scoreboard players operation #pt sacks.calc += @s sack.waxed_exposed_chiseled_copper
scoreboard players operation #pt sacks.calc += @s sack.waxed_exposed_copper
scoreboard players operation #pt sacks.calc += @s sack.waxed_exposed_copper_bars
scoreboard players operation #pt sacks.calc += @s sack.waxed_exposed_copper_bulb
scoreboard players operation #pt sacks.calc += @s sack.waxed_exposed_copper_chain
scoreboard players operation #pt sacks.calc += @s sack.waxed_exposed_copper_chest
scoreboard players operation #pt sacks.calc += @s sack.waxed_exposed_copper_door
scoreboard players operation #pt sacks.calc += @s sack.waxed_exposed_copper_golem_statue
scoreboard players operation #pt sacks.calc += @s sack.waxed_exposed_copper_grate
scoreboard players operation #pt sacks.calc += @s sack.waxed_exposed_copper_lantern
scoreboard players operation #pt sacks.calc += @s sack.waxed_exposed_copper_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.waxed_exposed_cut_copper
scoreboard players operation #pt sacks.calc += @s sack.waxed_exposed_cut_copper_slab
scoreboard players operation #pt sacks.calc += @s sack.waxed_exposed_cut_copper_stairs
scoreboard players operation #pt sacks.calc += @s sack.waxed_oxidized_chiseled_copper
scoreboard players operation #pt sacks.calc += @s sack.waxed_oxidized_copper
scoreboard players operation #pt sacks.calc += @s sack.waxed_oxidized_copper_bars
scoreboard players operation #pt sacks.calc += @s sack.waxed_oxidized_copper_bulb
scoreboard players operation #pt sacks.calc += @s sack.waxed_oxidized_copper_chain
scoreboard players operation #pt sacks.calc += @s sack.waxed_oxidized_copper_chest
scoreboard players operation #pt sacks.calc += @s sack.waxed_oxidized_copper_door
scoreboard players operation #pt sacks.calc += @s sack.waxed_oxidized_copper_golem_statue
scoreboard players operation #pt sacks.calc += @s sack.waxed_oxidized_copper_grate
scoreboard players operation #pt sacks.calc += @s sack.waxed_oxidized_copper_lantern
scoreboard players operation #pt sacks.calc += @s sack.waxed_oxidized_copper_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.waxed_oxidized_cut_copper
scoreboard players operation #pt sacks.calc += @s sack.waxed_oxidized_cut_copper_slab
scoreboard players operation #pt sacks.calc += @s sack.waxed_oxidized_cut_copper_stairs
scoreboard players operation #pt sacks.calc += @s sack.waxed_weathered_chiseled_copper
scoreboard players operation #pt sacks.calc += @s sack.waxed_weathered_copper
scoreboard players operation #pt sacks.calc += @s sack.waxed_weathered_copper_bars
scoreboard players operation #pt sacks.calc += @s sack.waxed_weathered_copper_bulb
scoreboard players operation #pt sacks.calc += @s sack.waxed_weathered_copper_chain
scoreboard players operation #pt sacks.calc += @s sack.waxed_weathered_copper_chest
scoreboard players operation #pt sacks.calc += @s sack.waxed_weathered_copper_door
scoreboard players operation #pt sacks.calc += @s sack.waxed_weathered_copper_golem_statue
scoreboard players operation #pt sacks.calc += @s sack.waxed_weathered_copper_grate
scoreboard players operation #pt sacks.calc += @s sack.waxed_weathered_copper_lantern
scoreboard players operation #pt sacks.calc += @s sack.waxed_weathered_copper_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.waxed_weathered_cut_copper
scoreboard players operation #pt sacks.calc += @s sack.waxed_weathered_cut_copper_slab
scoreboard players operation #pt sacks.calc += @s sack.waxed_weathered_cut_copper_stairs
scoreboard players operation #pt sacks.calc += @s sack.weathered_chiseled_copper
scoreboard players operation #pt sacks.calc += @s sack.weathered_copper
scoreboard players operation #pt sacks.calc += @s sack.weathered_copper_bars
scoreboard players operation #pt sacks.calc += @s sack.weathered_copper_bulb
scoreboard players operation #pt sacks.calc += @s sack.weathered_copper_chain
scoreboard players operation #pt sacks.calc += @s sack.weathered_copper_chest
scoreboard players operation #pt sacks.calc += @s sack.weathered_copper_door
scoreboard players operation #pt sacks.calc += @s sack.weathered_copper_golem_statue
scoreboard players operation #pt sacks.calc += @s sack.weathered_copper_grate
scoreboard players operation #pt sacks.calc += @s sack.weathered_copper_lantern
scoreboard players operation #pt sacks.calc += @s sack.weathered_copper_trapdoor
scoreboard players operation #pt sacks.calc += @s sack.weathered_cut_copper
scoreboard players operation #pt sacks.calc += @s sack.weathered_cut_copper_slab
scoreboard players operation #pt sacks.calc += @s sack.weathered_cut_copper_stairs
scoreboard players operation #v sacks.calc = #pt sacks.calc
function sacks:fmt
data modify storage sacks:arg total set from storage sacks:fmt out
execute if score #pt sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored here yet. Store everything or Import fills it.","color":"gray"},"width":300}
execute if score #pt sacks.calc matches 1.. run function sacks:ui/part/vault_group_status/v_stone with storage sacks:arg
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
execute if score @s sack.amethyst_block matches 1.. run function sacks:ui/row {i:112}
execute if score @s sack.andesite_slab matches 1.. run function sacks:ui/row {i:115}
execute if score @s sack.andesite_stairs matches 1.. run function sacks:ui/row {i:116}
execute if score @s sack.andesite_wall matches 1.. run function sacks:ui/row {i:117}
execute if score @s sack.blackstone_slab matches 1.. run function sacks:ui/row {i:169}
execute if score @s sack.blackstone_stairs matches 1.. run function sacks:ui/row {i:170}
execute if score @s sack.blackstone_wall matches 1.. run function sacks:ui/row {i:171}
execute if score @s sack.calcite_pillar matches 1.. run function sacks:ui/row {i:246}
execute if score @s sack.calcite_slab matches 1.. run function sacks:ui/row {i:247}
execute if score @s sack.calcite_stairs matches 1.. run function sacks:ui/row {i:248}
execute if score @s sack.calcite_wall matches 1.. run function sacks:ui/row {i:249}
execute if score @s sack.cinnabar matches 1.. run function sacks:ui/row {i:326}
execute if score @s sack.cinnabar_slab matches 1.. run function sacks:ui/row {i:331}
execute if score @s sack.cinnabar_stairs matches 1.. run function sacks:ui/row {i:332}
execute if score @s sack.cinnabar_wall matches 1.. run function sacks:ui/row {i:333}
execute if score @s sack.clay matches 1.. run function sacks:ui/row {i:334}
execute if score @s sack.coal_block matches 1.. run function sacks:ui/row {i:337}
execute if score @s sack.coal_ore matches 1.. run function sacks:ui/row {i:338}
execute if score @s sack.cobbled_deepslate_slab matches 1.. run function sacks:ui/row {i:340}
execute if score @s sack.cobbled_deepslate_stairs matches 1.. run function sacks:ui/row {i:341}
execute if score @s sack.cobbled_deepslate_wall matches 1.. run function sacks:ui/row {i:342}
execute if score @s sack.cobblestone_slab matches 1.. run function sacks:ui/row {i:343}
execute if score @s sack.cobblestone_stairs matches 1.. run function sacks:ui/row {i:344}
execute if score @s sack.cobblestone_wall matches 1.. run function sacks:ui/row {i:345}
execute if score @s sack.copper_axe matches 1.. run function sacks:ui/row {i:425}
execute if score @s sack.copper_bars matches 1.. run function sacks:ui/row {i:426}
execute if score @s sack.copper_block matches 1.. run function sacks:ui/row {i:427}
execute if score @s sack.copper_boots matches 1.. run function sacks:ui/row {i:428}
execute if score @s sack.copper_bulb matches 1.. run function sacks:ui/row {i:429}
execute if score @s sack.copper_chain matches 1.. run function sacks:ui/row {i:430}
execute if score @s sack.copper_chest matches 1.. run function sacks:ui/row {i:431}
execute if score @s sack.copper_chestplate matches 1.. run function sacks:ui/row {i:432}
execute if score @s sack.copper_door matches 1.. run function sacks:ui/row {i:433}
execute if score @s sack.copper_golem_statue matches 1.. run function sacks:ui/row {i:434}
execute if score @s sack.copper_grate matches 1.. run function sacks:ui/row {i:435}
execute if score @s sack.copper_helmet matches 1.. run function sacks:ui/row {i:436}
execute if score @s sack.copper_hoe matches 1.. run function sacks:ui/row {i:437}
execute if score @s sack.copper_horse_armor matches 1.. run function sacks:ui/row {i:438}
execute if score @s sack.copper_lantern matches 1.. run function sacks:ui/row {i:439}
execute if score @s sack.copper_leggings matches 1.. run function sacks:ui/row {i:440}
execute if score @s sack.copper_nautilus_armor matches 1.. run function sacks:ui/row {i:441}
execute if score @s sack.copper_nugget matches 1.. run function sacks:ui/row {i:442}
execute if score @s sack.copper_ore matches 1.. run function sacks:ui/row {i:443}
execute if score @s sack.copper_pickaxe matches 1.. run function sacks:ui/row {i:444}
execute if score @s sack.copper_shovel matches 1.. run function sacks:ui/row {i:445}
execute if score @s sack.copper_spear matches 1.. run function sacks:ui/row {i:446}
execute if score @s sack.copper_sword matches 1.. run function sacks:ui/row {i:447}
execute if score @s sack.copper_torch matches 1.. run function sacks:ui/row {i:448}
execute if score @s sack.copper_trapdoor matches 1.. run function sacks:ui/row {i:449}
execute if score @s sack.cut_copper matches 1.. run function sacks:ui/row {i:478}
execute if score @s sack.cut_copper_slab matches 1.. run function sacks:ui/row {i:479}
execute if score @s sack.cut_copper_stairs matches 1.. run function sacks:ui/row {i:480}
execute if score @s sack.cut_red_sandstone matches 1.. run function sacks:ui/row {i:481}
execute if score @s sack.cut_red_sandstone_slab matches 1.. run function sacks:ui/row {i:482}
execute if score @s sack.cut_sandstone matches 1.. run function sacks:ui/row {i:483}
execute if score @s sack.cut_sandstone_slab matches 1.. run function sacks:ui/row {i:484}
execute if score @s sack.dark_prismarine matches 1.. run function sacks:ui/row {i:488}
execute if score @s sack.dark_prismarine_slab matches 1.. run function sacks:ui/row {i:489}
execute if score @s sack.dark_prismarine_stairs matches 1.. run function sacks:ui/row {i:490}
execute if score @s sack.deepslate_coal_ore matches 1.. run function sacks:ui/row {i:513}
execute if score @s sack.deepslate_copper_ore matches 1.. run function sacks:ui/row {i:514}
execute if score @s sack.deepslate_diamond_ore matches 1.. run function sacks:ui/row {i:515}
execute if score @s sack.deepslate_emerald_ore matches 1.. run function sacks:ui/row {i:516}
execute if score @s sack.deepslate_gold_ore matches 1.. run function sacks:ui/row {i:517}
execute if score @s sack.deepslate_iron_ore matches 1.. run function sacks:ui/row {i:518}
execute if score @s sack.deepslate_lapis_ore matches 1.. run function sacks:ui/row {i:519}
execute if score @s sack.deepslate_redstone_ore matches 1.. run function sacks:ui/row {i:520}
execute if score @s sack.diamond_block matches 1.. run function sacks:ui/row {i:529}
execute if score @s sack.diamond_ore matches 1.. run function sacks:ui/row {i:537}
execute if score @s sack.diorite_slab matches 1.. run function sacks:ui/row {i:542}
execute if score @s sack.diorite_stairs matches 1.. run function sacks:ui/row {i:543}
execute if score @s sack.diorite_wall matches 1.. run function sacks:ui/row {i:544}
execute if score @s sack.emerald_block matches 1.. run function sacks:ui/row {i:587}
execute if score @s sack.emerald_ore matches 1.. run function sacks:ui/row {i:588}
execute if score @s sack.exposed_chiseled_copper matches 1.. run function sacks:ui/row {i:602}
execute if score @s sack.exposed_copper matches 1.. run function sacks:ui/row {i:603}
execute if score @s sack.exposed_copper_bars matches 1.. run function sacks:ui/row {i:604}
execute if score @s sack.exposed_copper_bulb matches 1.. run function sacks:ui/row {i:605}
execute if score @s sack.exposed_copper_chain matches 1.. run function sacks:ui/row {i:606}
execute if score @s sack.exposed_copper_chest matches 1.. run function sacks:ui/row {i:607}
execute if score @s sack.exposed_copper_door matches 1.. run function sacks:ui/row {i:608}
execute if score @s sack.exposed_copper_golem_statue matches 1.. run function sacks:ui/row {i:609}
execute if score @s sack.exposed_copper_grate matches 1.. run function sacks:ui/row {i:610}
execute if score @s sack.exposed_copper_lantern matches 1.. run function sacks:ui/row {i:611}
execute if score @s sack.exposed_copper_trapdoor matches 1.. run function sacks:ui/row {i:612}
execute if score @s sack.exposed_cut_copper matches 1.. run function sacks:ui/row {i:613}
execute if score @s sack.exposed_cut_copper_slab matches 1.. run function sacks:ui/row {i:614}
execute if score @s sack.exposed_cut_copper_stairs matches 1.. run function sacks:ui/row {i:615}
execute if score @s sack.gilded_blackstone matches 1.. run function sacks:ui/row {i:670}
execute if score @s sack.glowstone matches 1.. run function sacks:ui/row {i:695}
execute if score @s sack.gold_block matches 1.. run function sacks:ui/row {i:697}
execute if score @s sack.gold_ore matches 1.. run function sacks:ui/row {i:698}
execute if score @s sack.granite_slab matches 1.. run function sacks:ui/row {i:714}
execute if score @s sack.granite_stairs matches 1.. run function sacks:ui/row {i:715}
execute if score @s sack.granite_wall matches 1.. run function sacks:ui/row {i:716}
execute if score @s sack.grindstone matches 1.. run function sacks:ui/row {i:718}
execute if score @s sack.blue_ice matches 1.. run function sacks:ui/row {i:771}
execute if score @s sack.ice matches 1.. run function sacks:ui/row {i:772}
execute if score @s sack.infested_cobblestone matches 1.. run function sacks:ui/row {i:777}
execute if score @s sack.infested_deepslate matches 1.. run function sacks:ui/row {i:779}
execute if score @s sack.infested_stone matches 1.. run function sacks:ui/row {i:781}
execute if score @s sack.iron_block matches 1.. run function sacks:ui/row {i:785}
execute if score @s sack.iron_ore matches 1.. run function sacks:ui/row {i:795}
execute if score @s sack.lapis_block matches 1.. run function sacks:ui/row {i:806}
execute if score @s sack.lapis_ore matches 1.. run function sacks:ui/row {i:807}
execute if score @s sack.lodestone matches 1.. run function sacks:ui/row {i:835}
execute if score @s sack.magma_block matches 1.. run function sacks:ui/row {i:847}
execute if score @s sack.mossy_cobblestone matches 1.. run function sacks:ui/row {i:860}
execute if score @s sack.mossy_cobblestone_slab matches 1.. run function sacks:ui/row {i:861}
execute if score @s sack.mossy_cobblestone_stairs matches 1.. run function sacks:ui/row {i:862}
execute if score @s sack.mossy_cobblestone_wall matches 1.. run function sacks:ui/row {i:863}
execute if score @s sack.muddy_mangrove_roots matches 1.. run function sacks:ui/row {i:873}
execute if score @s sack.nether_gold_ore matches 1.. run function sacks:ui/row {i:917}
execute if score @s sack.nether_quartz_ore matches 1.. run function sacks:ui/row {i:918}
execute if score @s sack.netherite_block matches 1.. run function sacks:ui/row {i:923}
execute if score @s sack.oxidized_chiseled_copper matches 1.. run function sacks:ui/row {i:949}
execute if score @s sack.oxidized_copper matches 1.. run function sacks:ui/row {i:950}
execute if score @s sack.oxidized_copper_bars matches 1.. run function sacks:ui/row {i:951}
execute if score @s sack.oxidized_copper_bulb matches 1.. run function sacks:ui/row {i:952}
execute if score @s sack.oxidized_copper_chain matches 1.. run function sacks:ui/row {i:953}
execute if score @s sack.oxidized_copper_chest matches 1.. run function sacks:ui/row {i:954}
execute if score @s sack.oxidized_copper_door matches 1.. run function sacks:ui/row {i:955}
execute if score @s sack.oxidized_copper_golem_statue matches 1.. run function sacks:ui/row {i:956}
execute if score @s sack.oxidized_copper_grate matches 1.. run function sacks:ui/row {i:957}
execute if score @s sack.oxidized_copper_lantern matches 1.. run function sacks:ui/row {i:958}
execute if score @s sack.oxidized_copper_trapdoor matches 1.. run function sacks:ui/row {i:959}
execute if score @s sack.oxidized_cut_copper matches 1.. run function sacks:ui/row {i:960}
execute if score @s sack.oxidized_cut_copper_slab matches 1.. run function sacks:ui/row {i:961}
execute if score @s sack.oxidized_cut_copper_stairs matches 1.. run function sacks:ui/row {i:962}
execute if score @s sack.packed_ice matches 1.. run function sacks:ui/row {i:964}
execute if score @s sack.packed_mud matches 1.. run function sacks:ui/row {i:969}
execute if score @s sack.pointed_dripstone matches 1.. run function sacks:ui/row {i:999}
execute if score @s sack.polished_andesite matches 1.. run function sacks:ui/row {i:1000}
execute if score @s sack.polished_andesite_slab matches 1.. run function sacks:ui/row {i:1001}
execute if score @s sack.polished_andesite_stairs matches 1.. run function sacks:ui/row {i:1002}
execute if score @s sack.polished_basalt matches 1.. run function sacks:ui/row {i:1003}
execute if score @s sack.polished_blackstone matches 1.. run function sacks:ui/row {i:1004}
execute if score @s sack.polished_blackstone_button matches 1.. run function sacks:ui/row {i:1009}
execute if score @s sack.polished_blackstone_pressure_plate matches 1.. run function sacks:ui/row {i:1010}
execute if score @s sack.polished_blackstone_slab matches 1.. run function sacks:ui/row {i:1011}
execute if score @s sack.polished_blackstone_stairs matches 1.. run function sacks:ui/row {i:1012}
execute if score @s sack.polished_blackstone_wall matches 1.. run function sacks:ui/row {i:1013}
execute if score @s sack.polished_calcite matches 1.. run function sacks:ui/row {i:1014}
execute if score @s sack.polished_calcite_slab matches 1.. run function sacks:ui/row {i:1019}
execute if score @s sack.polished_calcite_stairs matches 1.. run function sacks:ui/row {i:1020}
execute if score @s sack.polished_calcite_wall matches 1.. run function sacks:ui/row {i:1021}
execute if score @s sack.polished_cinnabar matches 1.. run function sacks:ui/row {i:1022}
execute if score @s sack.polished_cinnabar_slab matches 1.. run function sacks:ui/row {i:1023}
execute if score @s sack.polished_cinnabar_stairs matches 1.. run function sacks:ui/row {i:1024}
execute if score @s sack.polished_cinnabar_wall matches 1.. run function sacks:ui/row {i:1025}
execute if score @s sack.polished_deepslate matches 1.. run function sacks:ui/row {i:1026}
execute if score @s sack.polished_deepslate_slab matches 1.. run function sacks:ui/row {i:1027}
execute if score @s sack.polished_deepslate_stairs matches 1.. run function sacks:ui/row {i:1028}
execute if score @s sack.polished_deepslate_wall matches 1.. run function sacks:ui/row {i:1029}
execute if score @s sack.polished_diorite matches 1.. run function sacks:ui/row {i:1030}
execute if score @s sack.polished_diorite_slab matches 1.. run function sacks:ui/row {i:1031}
execute if score @s sack.polished_diorite_stairs matches 1.. run function sacks:ui/row {i:1032}
execute if score @s sack.polished_granite matches 1.. run function sacks:ui/row {i:1033}
execute if score @s sack.polished_granite_slab matches 1.. run function sacks:ui/row {i:1034}
execute if score @s sack.polished_granite_stairs matches 1.. run function sacks:ui/row {i:1035}
execute if score @s sack.polished_sulfur matches 1.. run function sacks:ui/row {i:1036}
execute if score @s sack.polished_sulfur_slab matches 1.. run function sacks:ui/row {i:1037}
execute if score @s sack.polished_sulfur_stairs matches 1.. run function sacks:ui/row {i:1038}
execute if score @s sack.polished_sulfur_wall matches 1.. run function sacks:ui/row {i:1039}
execute if score @s sack.polished_tuff matches 1.. run function sacks:ui/row {i:1040}
execute if score @s sack.polished_tuff_slab matches 1.. run function sacks:ui/row {i:1041}
execute if score @s sack.polished_tuff_stairs matches 1.. run function sacks:ui/row {i:1042}
execute if score @s sack.polished_tuff_wall matches 1.. run function sacks:ui/row {i:1043}
execute if score @s sack.prismarine matches 1.. run function sacks:ui/row {i:1085}
execute if score @s sack.prismarine_crystals matches 1.. run function sacks:ui/row {i:1089}
execute if score @s sack.prismarine_shard matches 1.. run function sacks:ui/row {i:1090}
execute if score @s sack.prismarine_slab matches 1.. run function sacks:ui/row {i:1091}
execute if score @s sack.prismarine_stairs matches 1.. run function sacks:ui/row {i:1092}
execute if score @s sack.prismarine_wall matches 1.. run function sacks:ui/row {i:1093}
execute if score @s sack.purpur_block matches 1.. run function sacks:ui/row {i:1099}
execute if score @s sack.purpur_pillar matches 1.. run function sacks:ui/row {i:1100}
execute if score @s sack.purpur_slab matches 1.. run function sacks:ui/row {i:1101}
execute if score @s sack.purpur_stairs matches 1.. run function sacks:ui/row {i:1102}
execute if score @s sack.quartz_block matches 1.. run function sacks:ui/row {i:1104}
execute if score @s sack.quartz_pillar matches 1.. run function sacks:ui/row {i:1106}
execute if score @s sack.quartz_slab matches 1.. run function sacks:ui/row {i:1107}
execute if score @s sack.quartz_stairs matches 1.. run function sacks:ui/row {i:1108}
execute if score @s sack.raw_copper_block matches 1.. run function sacks:ui/row {i:1115}
execute if score @s sack.raw_gold_block matches 1.. run function sacks:ui/row {i:1116}
execute if score @s sack.raw_iron_block matches 1.. run function sacks:ui/row {i:1117}
execute if score @s sack.redstone_block matches 1.. run function sacks:ui/row {i:1119}
execute if score @s sack.redstone_lamp matches 1.. run function sacks:ui/row {i:1120}
execute if score @s sack.redstone_ore matches 1.. run function sacks:ui/row {i:1121}
execute if score @s sack.redstone_torch matches 1.. run function sacks:ui/row {i:1122}
execute if score @s sack.resin_block matches 1.. run function sacks:ui/row {i:1125}
execute if score @s sack.resin_clump matches 1.. run function sacks:ui/row {i:1131}
execute if score @s sack.red_sandstone_slab matches 1.. run function sacks:ui/row {i:1141}
execute if score @s sack.sandstone_slab matches 1.. run function sacks:ui/row {i:1142}
execute if score @s sack.red_sandstone_stairs matches 1.. run function sacks:ui/row {i:1143}
execute if score @s sack.sandstone_stairs matches 1.. run function sacks:ui/row {i:1144}
execute if score @s sack.red_sandstone_wall matches 1.. run function sacks:ui/row {i:1145}
execute if score @s sack.sandstone_wall matches 1.. run function sacks:ui/row {i:1146}
execute if score @s sack.smooth_basalt matches 1.. run function sacks:ui/row {i:1215}
execute if score @s sack.smooth_quartz matches 1.. run function sacks:ui/row {i:1216}
execute if score @s sack.smooth_quartz_slab matches 1.. run function sacks:ui/row {i:1217}
execute if score @s sack.smooth_quartz_stairs matches 1.. run function sacks:ui/row {i:1218}
execute if score @s sack.smooth_red_sandstone matches 1.. run function sacks:ui/row {i:1219}
execute if score @s sack.smooth_red_sandstone_slab matches 1.. run function sacks:ui/row {i:1220}
execute if score @s sack.smooth_red_sandstone_stairs matches 1.. run function sacks:ui/row {i:1221}
execute if score @s sack.smooth_sandstone matches 1.. run function sacks:ui/row {i:1222}
execute if score @s sack.smooth_sandstone_slab matches 1.. run function sacks:ui/row {i:1223}
execute if score @s sack.smooth_sandstone_stairs matches 1.. run function sacks:ui/row {i:1224}
execute if score @s sack.smooth_stone_slab matches 1.. run function sacks:ui/row {i:1225}
execute if score @s sack.snow_block matches 1.. run function sacks:ui/row {i:1230}
execute if score @s sack.stone_axe matches 1.. run function sacks:ui/row {i:1292}
execute if score @s sack.stone_button matches 1.. run function sacks:ui/row {i:1297}
execute if score @s sack.stone_hoe matches 1.. run function sacks:ui/row {i:1298}
execute if score @s sack.stone_pickaxe matches 1.. run function sacks:ui/row {i:1299}
execute if score @s sack.stone_pressure_plate matches 1.. run function sacks:ui/row {i:1300}
execute if score @s sack.stone_shovel matches 1.. run function sacks:ui/row {i:1301}
execute if score @s sack.stone_slab matches 1.. run function sacks:ui/row {i:1302}
execute if score @s sack.stone_spear matches 1.. run function sacks:ui/row {i:1303}
execute if score @s sack.stone_stairs matches 1.. run function sacks:ui/row {i:1304}
execute if score @s sack.stone_sword matches 1.. run function sacks:ui/row {i:1305}
execute if score @s sack.stonecutter matches 1.. run function sacks:ui/row {i:1306}
execute if score @s sack.tuff_slab matches 1.. run function sacks:ui/row {i:1379}
execute if score @s sack.tuff_stairs matches 1.. run function sacks:ui/row {i:1380}
execute if score @s sack.tuff_wall matches 1.. run function sacks:ui/row {i:1381}
execute if score @s sack.waxed_chiseled_copper matches 1.. run function sacks:ui/row {i:1397}
execute if score @s sack.waxed_copper_bars matches 1.. run function sacks:ui/row {i:1398}
execute if score @s sack.waxed_copper_block matches 1.. run function sacks:ui/row {i:1399}
execute if score @s sack.waxed_copper_bulb matches 1.. run function sacks:ui/row {i:1400}
execute if score @s sack.waxed_copper_chain matches 1.. run function sacks:ui/row {i:1401}
execute if score @s sack.waxed_copper_chest matches 1.. run function sacks:ui/row {i:1402}
execute if score @s sack.waxed_copper_door matches 1.. run function sacks:ui/row {i:1403}
execute if score @s sack.waxed_copper_golem_statue matches 1.. run function sacks:ui/row {i:1404}
execute if score @s sack.waxed_copper_grate matches 1.. run function sacks:ui/row {i:1405}
execute if score @s sack.waxed_copper_lantern matches 1.. run function sacks:ui/row {i:1406}
execute if score @s sack.waxed_copper_trapdoor matches 1.. run function sacks:ui/row {i:1407}
execute if score @s sack.waxed_cut_copper matches 1.. run function sacks:ui/row {i:1408}
execute if score @s sack.waxed_cut_copper_slab matches 1.. run function sacks:ui/row {i:1409}
execute if score @s sack.waxed_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1410}
execute if score @s sack.waxed_exposed_chiseled_copper matches 1.. run function sacks:ui/row {i:1411}
execute if score @s sack.waxed_exposed_copper matches 1.. run function sacks:ui/row {i:1412}
execute if score @s sack.waxed_exposed_copper_bars matches 1.. run function sacks:ui/row {i:1413}
execute if score @s sack.waxed_exposed_copper_bulb matches 1.. run function sacks:ui/row {i:1414}
execute if score @s sack.waxed_exposed_copper_chain matches 1.. run function sacks:ui/row {i:1415}
execute if score @s sack.waxed_exposed_copper_chest matches 1.. run function sacks:ui/row {i:1416}
execute if score @s sack.waxed_exposed_copper_door matches 1.. run function sacks:ui/row {i:1417}
execute if score @s sack.waxed_exposed_copper_golem_statue matches 1.. run function sacks:ui/row {i:1418}
execute if score @s sack.waxed_exposed_copper_grate matches 1.. run function sacks:ui/row {i:1419}
execute if score @s sack.waxed_exposed_copper_lantern matches 1.. run function sacks:ui/row {i:1420}
execute if score @s sack.waxed_exposed_copper_trapdoor matches 1.. run function sacks:ui/row {i:1421}
execute if score @s sack.waxed_exposed_cut_copper matches 1.. run function sacks:ui/row {i:1422}
execute if score @s sack.waxed_exposed_cut_copper_slab matches 1.. run function sacks:ui/row {i:1423}
execute if score @s sack.waxed_exposed_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1424}
execute if score @s sack.waxed_oxidized_chiseled_copper matches 1.. run function sacks:ui/row {i:1427}
execute if score @s sack.waxed_oxidized_copper matches 1.. run function sacks:ui/row {i:1428}
execute if score @s sack.waxed_oxidized_copper_bars matches 1.. run function sacks:ui/row {i:1429}
execute if score @s sack.waxed_oxidized_copper_bulb matches 1.. run function sacks:ui/row {i:1430}
execute if score @s sack.waxed_oxidized_copper_chain matches 1.. run function sacks:ui/row {i:1431}
execute if score @s sack.waxed_oxidized_copper_chest matches 1.. run function sacks:ui/row {i:1432}
execute if score @s sack.waxed_oxidized_copper_door matches 1.. run function sacks:ui/row {i:1433}
execute if score @s sack.waxed_oxidized_copper_golem_statue matches 1.. run function sacks:ui/row {i:1434}
execute if score @s sack.waxed_oxidized_copper_grate matches 1.. run function sacks:ui/row {i:1435}
execute if score @s sack.waxed_oxidized_copper_lantern matches 1.. run function sacks:ui/row {i:1436}
execute if score @s sack.waxed_oxidized_copper_trapdoor matches 1.. run function sacks:ui/row {i:1437}
execute if score @s sack.waxed_oxidized_cut_copper matches 1.. run function sacks:ui/row {i:1438}
execute if score @s sack.waxed_oxidized_cut_copper_slab matches 1.. run function sacks:ui/row {i:1439}
execute if score @s sack.waxed_oxidized_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1440}
execute if score @s sack.waxed_weathered_chiseled_copper matches 1.. run function sacks:ui/row {i:1442}
execute if score @s sack.waxed_weathered_copper matches 1.. run function sacks:ui/row {i:1443}
execute if score @s sack.waxed_weathered_copper_bars matches 1.. run function sacks:ui/row {i:1444}
execute if score @s sack.waxed_weathered_copper_bulb matches 1.. run function sacks:ui/row {i:1445}
execute if score @s sack.waxed_weathered_copper_chain matches 1.. run function sacks:ui/row {i:1446}
execute if score @s sack.waxed_weathered_copper_chest matches 1.. run function sacks:ui/row {i:1447}
execute if score @s sack.waxed_weathered_copper_door matches 1.. run function sacks:ui/row {i:1448}
execute if score @s sack.waxed_weathered_copper_golem_statue matches 1.. run function sacks:ui/row {i:1449}
execute if score @s sack.waxed_weathered_copper_grate matches 1.. run function sacks:ui/row {i:1450}
execute if score @s sack.waxed_weathered_copper_lantern matches 1.. run function sacks:ui/row {i:1451}
execute if score @s sack.waxed_weathered_copper_trapdoor matches 1.. run function sacks:ui/row {i:1452}
execute if score @s sack.waxed_weathered_cut_copper matches 1.. run function sacks:ui/row {i:1453}
execute if score @s sack.waxed_weathered_cut_copper_slab matches 1.. run function sacks:ui/row {i:1454}
execute if score @s sack.waxed_weathered_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1455}
execute if score @s sack.weathered_chiseled_copper matches 1.. run function sacks:ui/row {i:1458}
execute if score @s sack.weathered_copper matches 1.. run function sacks:ui/row {i:1459}
execute if score @s sack.weathered_copper_bars matches 1.. run function sacks:ui/row {i:1460}
execute if score @s sack.weathered_copper_bulb matches 1.. run function sacks:ui/row {i:1461}
execute if score @s sack.weathered_copper_chain matches 1.. run function sacks:ui/row {i:1462}
execute if score @s sack.weathered_copper_chest matches 1.. run function sacks:ui/row {i:1463}
execute if score @s sack.weathered_copper_door matches 1.. run function sacks:ui/row {i:1464}
execute if score @s sack.weathered_copper_golem_statue matches 1.. run function sacks:ui/row {i:1465}
execute if score @s sack.weathered_copper_grate matches 1.. run function sacks:ui/row {i:1466}
execute if score @s sack.weathered_copper_lantern matches 1.. run function sacks:ui/row {i:1467}
execute if score @s sack.weathered_copper_trapdoor matches 1.. run function sacks:ui/row {i:1468}
execute if score @s sack.weathered_cut_copper matches 1.. run function sacks:ui/row {i:1469}
execute if score @s sack.weathered_cut_copper_slab matches 1.. run function sacks:ui/row {i:1470}
execute if score @s sack.weathered_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1471}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Vault","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 4"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
