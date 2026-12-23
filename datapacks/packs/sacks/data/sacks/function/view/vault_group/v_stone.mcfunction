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
execute if score @s sack.cinnabar matches 1.. run function sacks:ui/row {i:319}
execute if score @s sack.cinnabar_slab matches 1.. run function sacks:ui/row {i:324}
execute if score @s sack.cinnabar_stairs matches 1.. run function sacks:ui/row {i:325}
execute if score @s sack.cinnabar_wall matches 1.. run function sacks:ui/row {i:326}
execute if score @s sack.clay matches 1.. run function sacks:ui/row {i:327}
execute if score @s sack.coal_block matches 1.. run function sacks:ui/row {i:330}
execute if score @s sack.coal_ore matches 1.. run function sacks:ui/row {i:331}
execute if score @s sack.cobbled_deepslate_slab matches 1.. run function sacks:ui/row {i:333}
execute if score @s sack.cobbled_deepslate_stairs matches 1.. run function sacks:ui/row {i:334}
execute if score @s sack.cobbled_deepslate_wall matches 1.. run function sacks:ui/row {i:335}
execute if score @s sack.cobblestone_slab matches 1.. run function sacks:ui/row {i:336}
execute if score @s sack.cobblestone_stairs matches 1.. run function sacks:ui/row {i:337}
execute if score @s sack.cobblestone_wall matches 1.. run function sacks:ui/row {i:338}
execute if score @s sack.copper_axe matches 1.. run function sacks:ui/row {i:418}
execute if score @s sack.copper_bars matches 1.. run function sacks:ui/row {i:419}
execute if score @s sack.copper_block matches 1.. run function sacks:ui/row {i:420}
execute if score @s sack.copper_boots matches 1.. run function sacks:ui/row {i:421}
execute if score @s sack.copper_bulb matches 1.. run function sacks:ui/row {i:422}
execute if score @s sack.copper_chain matches 1.. run function sacks:ui/row {i:423}
execute if score @s sack.copper_chest matches 1.. run function sacks:ui/row {i:424}
execute if score @s sack.copper_chestplate matches 1.. run function sacks:ui/row {i:425}
execute if score @s sack.copper_door matches 1.. run function sacks:ui/row {i:426}
execute if score @s sack.copper_golem_statue matches 1.. run function sacks:ui/row {i:427}
execute if score @s sack.copper_grate matches 1.. run function sacks:ui/row {i:428}
execute if score @s sack.copper_helmet matches 1.. run function sacks:ui/row {i:429}
execute if score @s sack.copper_hoe matches 1.. run function sacks:ui/row {i:430}
execute if score @s sack.copper_horse_armor matches 1.. run function sacks:ui/row {i:431}
execute if score @s sack.copper_lantern matches 1.. run function sacks:ui/row {i:432}
execute if score @s sack.copper_leggings matches 1.. run function sacks:ui/row {i:433}
execute if score @s sack.copper_nautilus_armor matches 1.. run function sacks:ui/row {i:434}
execute if score @s sack.copper_nugget matches 1.. run function sacks:ui/row {i:435}
execute if score @s sack.copper_ore matches 1.. run function sacks:ui/row {i:436}
execute if score @s sack.copper_pickaxe matches 1.. run function sacks:ui/row {i:437}
execute if score @s sack.copper_shovel matches 1.. run function sacks:ui/row {i:438}
execute if score @s sack.copper_spear matches 1.. run function sacks:ui/row {i:439}
execute if score @s sack.copper_sword matches 1.. run function sacks:ui/row {i:440}
execute if score @s sack.copper_torch matches 1.. run function sacks:ui/row {i:441}
execute if score @s sack.copper_trapdoor matches 1.. run function sacks:ui/row {i:442}
execute if score @s sack.cut_copper matches 1.. run function sacks:ui/row {i:471}
execute if score @s sack.cut_copper_slab matches 1.. run function sacks:ui/row {i:472}
execute if score @s sack.cut_copper_stairs matches 1.. run function sacks:ui/row {i:473}
execute if score @s sack.cut_red_sandstone matches 1.. run function sacks:ui/row {i:474}
execute if score @s sack.cut_red_sandstone_slab matches 1.. run function sacks:ui/row {i:475}
execute if score @s sack.cut_sandstone matches 1.. run function sacks:ui/row {i:476}
execute if score @s sack.cut_sandstone_slab matches 1.. run function sacks:ui/row {i:477}
execute if score @s sack.dark_prismarine matches 1.. run function sacks:ui/row {i:481}
execute if score @s sack.dark_prismarine_slab matches 1.. run function sacks:ui/row {i:482}
execute if score @s sack.dark_prismarine_stairs matches 1.. run function sacks:ui/row {i:483}
execute if score @s sack.deepslate_coal_ore matches 1.. run function sacks:ui/row {i:506}
execute if score @s sack.deepslate_copper_ore matches 1.. run function sacks:ui/row {i:507}
execute if score @s sack.deepslate_diamond_ore matches 1.. run function sacks:ui/row {i:508}
execute if score @s sack.deepslate_emerald_ore matches 1.. run function sacks:ui/row {i:509}
execute if score @s sack.deepslate_gold_ore matches 1.. run function sacks:ui/row {i:510}
execute if score @s sack.deepslate_iron_ore matches 1.. run function sacks:ui/row {i:511}
execute if score @s sack.deepslate_lapis_ore matches 1.. run function sacks:ui/row {i:512}
execute if score @s sack.deepslate_redstone_ore matches 1.. run function sacks:ui/row {i:513}
execute if score @s sack.diamond_block matches 1.. run function sacks:ui/row {i:522}
execute if score @s sack.diamond_ore matches 1.. run function sacks:ui/row {i:530}
execute if score @s sack.diorite_slab matches 1.. run function sacks:ui/row {i:535}
execute if score @s sack.diorite_stairs matches 1.. run function sacks:ui/row {i:536}
execute if score @s sack.diorite_wall matches 1.. run function sacks:ui/row {i:537}
execute if score @s sack.emerald_block matches 1.. run function sacks:ui/row {i:580}
execute if score @s sack.emerald_ore matches 1.. run function sacks:ui/row {i:581}
execute if score @s sack.exposed_chiseled_copper matches 1.. run function sacks:ui/row {i:595}
execute if score @s sack.exposed_copper matches 1.. run function sacks:ui/row {i:596}
execute if score @s sack.exposed_copper_bars matches 1.. run function sacks:ui/row {i:597}
execute if score @s sack.exposed_copper_bulb matches 1.. run function sacks:ui/row {i:598}
execute if score @s sack.exposed_copper_chain matches 1.. run function sacks:ui/row {i:599}
execute if score @s sack.exposed_copper_chest matches 1.. run function sacks:ui/row {i:600}
execute if score @s sack.exposed_copper_door matches 1.. run function sacks:ui/row {i:601}
execute if score @s sack.exposed_copper_golem_statue matches 1.. run function sacks:ui/row {i:602}
execute if score @s sack.exposed_copper_grate matches 1.. run function sacks:ui/row {i:603}
execute if score @s sack.exposed_copper_lantern matches 1.. run function sacks:ui/row {i:604}
execute if score @s sack.exposed_copper_trapdoor matches 1.. run function sacks:ui/row {i:605}
execute if score @s sack.exposed_cut_copper matches 1.. run function sacks:ui/row {i:606}
execute if score @s sack.exposed_cut_copper_slab matches 1.. run function sacks:ui/row {i:607}
execute if score @s sack.exposed_cut_copper_stairs matches 1.. run function sacks:ui/row {i:608}
execute if score @s sack.gilded_blackstone matches 1.. run function sacks:ui/row {i:663}
execute if score @s sack.glowstone matches 1.. run function sacks:ui/row {i:688}
execute if score @s sack.gold_block matches 1.. run function sacks:ui/row {i:690}
execute if score @s sack.gold_ore matches 1.. run function sacks:ui/row {i:691}
execute if score @s sack.granite_slab matches 1.. run function sacks:ui/row {i:707}
execute if score @s sack.granite_stairs matches 1.. run function sacks:ui/row {i:708}
execute if score @s sack.granite_wall matches 1.. run function sacks:ui/row {i:709}
execute if score @s sack.grindstone matches 1.. run function sacks:ui/row {i:711}
execute if score @s sack.blue_ice matches 1.. run function sacks:ui/row {i:764}
execute if score @s sack.ice matches 1.. run function sacks:ui/row {i:765}
execute if score @s sack.infested_cobblestone matches 1.. run function sacks:ui/row {i:767}
execute if score @s sack.infested_deepslate matches 1.. run function sacks:ui/row {i:769}
execute if score @s sack.infested_stone matches 1.. run function sacks:ui/row {i:771}
execute if score @s sack.iron_block matches 1.. run function sacks:ui/row {i:775}
execute if score @s sack.iron_ore matches 1.. run function sacks:ui/row {i:785}
execute if score @s sack.lapis_block matches 1.. run function sacks:ui/row {i:796}
execute if score @s sack.lapis_ore matches 1.. run function sacks:ui/row {i:797}
execute if score @s sack.lodestone matches 1.. run function sacks:ui/row {i:825}
execute if score @s sack.magma_block matches 1.. run function sacks:ui/row {i:837}
execute if score @s sack.mossy_cobblestone matches 1.. run function sacks:ui/row {i:850}
execute if score @s sack.mossy_cobblestone_slab matches 1.. run function sacks:ui/row {i:851}
execute if score @s sack.mossy_cobblestone_stairs matches 1.. run function sacks:ui/row {i:852}
execute if score @s sack.mossy_cobblestone_wall matches 1.. run function sacks:ui/row {i:853}
execute if score @s sack.muddy_mangrove_roots matches 1.. run function sacks:ui/row {i:863}
execute if score @s sack.nether_gold_ore matches 1.. run function sacks:ui/row {i:906}
execute if score @s sack.nether_quartz_ore matches 1.. run function sacks:ui/row {i:907}
execute if score @s sack.netherite_block matches 1.. run function sacks:ui/row {i:912}
execute if score @s sack.oxidized_chiseled_copper matches 1.. run function sacks:ui/row {i:938}
execute if score @s sack.oxidized_copper matches 1.. run function sacks:ui/row {i:939}
execute if score @s sack.oxidized_copper_bars matches 1.. run function sacks:ui/row {i:940}
execute if score @s sack.oxidized_copper_bulb matches 1.. run function sacks:ui/row {i:941}
execute if score @s sack.oxidized_copper_chain matches 1.. run function sacks:ui/row {i:942}
execute if score @s sack.oxidized_copper_chest matches 1.. run function sacks:ui/row {i:943}
execute if score @s sack.oxidized_copper_door matches 1.. run function sacks:ui/row {i:944}
execute if score @s sack.oxidized_copper_golem_statue matches 1.. run function sacks:ui/row {i:945}
execute if score @s sack.oxidized_copper_grate matches 1.. run function sacks:ui/row {i:946}
execute if score @s sack.oxidized_copper_lantern matches 1.. run function sacks:ui/row {i:947}
execute if score @s sack.oxidized_copper_trapdoor matches 1.. run function sacks:ui/row {i:948}
execute if score @s sack.oxidized_cut_copper matches 1.. run function sacks:ui/row {i:949}
execute if score @s sack.oxidized_cut_copper_slab matches 1.. run function sacks:ui/row {i:950}
execute if score @s sack.oxidized_cut_copper_stairs matches 1.. run function sacks:ui/row {i:951}
execute if score @s sack.packed_ice matches 1.. run function sacks:ui/row {i:953}
execute if score @s sack.packed_mud matches 1.. run function sacks:ui/row {i:954}
execute if score @s sack.pointed_dripstone matches 1.. run function sacks:ui/row {i:984}
execute if score @s sack.polished_andesite matches 1.. run function sacks:ui/row {i:985}
execute if score @s sack.polished_andesite_slab matches 1.. run function sacks:ui/row {i:986}
execute if score @s sack.polished_andesite_stairs matches 1.. run function sacks:ui/row {i:987}
execute if score @s sack.polished_basalt matches 1.. run function sacks:ui/row {i:988}
execute if score @s sack.polished_blackstone matches 1.. run function sacks:ui/row {i:989}
execute if score @s sack.polished_blackstone_button matches 1.. run function sacks:ui/row {i:994}
execute if score @s sack.polished_blackstone_pressure_plate matches 1.. run function sacks:ui/row {i:995}
execute if score @s sack.polished_blackstone_slab matches 1.. run function sacks:ui/row {i:996}
execute if score @s sack.polished_blackstone_stairs matches 1.. run function sacks:ui/row {i:997}
execute if score @s sack.polished_blackstone_wall matches 1.. run function sacks:ui/row {i:998}
execute if score @s sack.polished_cinnabar matches 1.. run function sacks:ui/row {i:999}
execute if score @s sack.polished_cinnabar_slab matches 1.. run function sacks:ui/row {i:1000}
execute if score @s sack.polished_cinnabar_stairs matches 1.. run function sacks:ui/row {i:1001}
execute if score @s sack.polished_cinnabar_wall matches 1.. run function sacks:ui/row {i:1002}
execute if score @s sack.polished_deepslate matches 1.. run function sacks:ui/row {i:1003}
execute if score @s sack.polished_deepslate_slab matches 1.. run function sacks:ui/row {i:1004}
execute if score @s sack.polished_deepslate_stairs matches 1.. run function sacks:ui/row {i:1005}
execute if score @s sack.polished_deepslate_wall matches 1.. run function sacks:ui/row {i:1006}
execute if score @s sack.polished_diorite matches 1.. run function sacks:ui/row {i:1007}
execute if score @s sack.polished_diorite_slab matches 1.. run function sacks:ui/row {i:1008}
execute if score @s sack.polished_diorite_stairs matches 1.. run function sacks:ui/row {i:1009}
execute if score @s sack.polished_granite matches 1.. run function sacks:ui/row {i:1010}
execute if score @s sack.polished_granite_slab matches 1.. run function sacks:ui/row {i:1011}
execute if score @s sack.polished_granite_stairs matches 1.. run function sacks:ui/row {i:1012}
execute if score @s sack.polished_sulfur matches 1.. run function sacks:ui/row {i:1013}
execute if score @s sack.polished_sulfur_slab matches 1.. run function sacks:ui/row {i:1014}
execute if score @s sack.polished_sulfur_stairs matches 1.. run function sacks:ui/row {i:1015}
execute if score @s sack.polished_sulfur_wall matches 1.. run function sacks:ui/row {i:1016}
execute if score @s sack.polished_tuff matches 1.. run function sacks:ui/row {i:1017}
execute if score @s sack.polished_tuff_slab matches 1.. run function sacks:ui/row {i:1018}
execute if score @s sack.polished_tuff_stairs matches 1.. run function sacks:ui/row {i:1019}
execute if score @s sack.polished_tuff_wall matches 1.. run function sacks:ui/row {i:1020}
execute if score @s sack.prismarine matches 1.. run function sacks:ui/row {i:1062}
execute if score @s sack.prismarine_crystals matches 1.. run function sacks:ui/row {i:1066}
execute if score @s sack.prismarine_shard matches 1.. run function sacks:ui/row {i:1067}
execute if score @s sack.prismarine_slab matches 1.. run function sacks:ui/row {i:1068}
execute if score @s sack.prismarine_stairs matches 1.. run function sacks:ui/row {i:1069}
execute if score @s sack.prismarine_wall matches 1.. run function sacks:ui/row {i:1070}
execute if score @s sack.purpur_block matches 1.. run function sacks:ui/row {i:1076}
execute if score @s sack.purpur_pillar matches 1.. run function sacks:ui/row {i:1077}
execute if score @s sack.purpur_slab matches 1.. run function sacks:ui/row {i:1078}
execute if score @s sack.purpur_stairs matches 1.. run function sacks:ui/row {i:1079}
execute if score @s sack.quartz_block matches 1.. run function sacks:ui/row {i:1081}
execute if score @s sack.quartz_pillar matches 1.. run function sacks:ui/row {i:1083}
execute if score @s sack.quartz_slab matches 1.. run function sacks:ui/row {i:1084}
execute if score @s sack.quartz_stairs matches 1.. run function sacks:ui/row {i:1085}
execute if score @s sack.raw_copper_block matches 1.. run function sacks:ui/row {i:1092}
execute if score @s sack.raw_gold_block matches 1.. run function sacks:ui/row {i:1093}
execute if score @s sack.raw_iron_block matches 1.. run function sacks:ui/row {i:1094}
execute if score @s sack.redstone_block matches 1.. run function sacks:ui/row {i:1096}
execute if score @s sack.redstone_lamp matches 1.. run function sacks:ui/row {i:1097}
execute if score @s sack.redstone_ore matches 1.. run function sacks:ui/row {i:1098}
execute if score @s sack.redstone_torch matches 1.. run function sacks:ui/row {i:1099}
execute if score @s sack.resin_block matches 1.. run function sacks:ui/row {i:1102}
execute if score @s sack.resin_clump matches 1.. run function sacks:ui/row {i:1108}
execute if score @s sack.red_sandstone_slab matches 1.. run function sacks:ui/row {i:1118}
execute if score @s sack.sandstone_slab matches 1.. run function sacks:ui/row {i:1119}
execute if score @s sack.red_sandstone_stairs matches 1.. run function sacks:ui/row {i:1120}
execute if score @s sack.sandstone_stairs matches 1.. run function sacks:ui/row {i:1121}
execute if score @s sack.red_sandstone_wall matches 1.. run function sacks:ui/row {i:1122}
execute if score @s sack.sandstone_wall matches 1.. run function sacks:ui/row {i:1123}
execute if score @s sack.smooth_basalt matches 1.. run function sacks:ui/row {i:1192}
execute if score @s sack.smooth_quartz matches 1.. run function sacks:ui/row {i:1193}
execute if score @s sack.smooth_quartz_slab matches 1.. run function sacks:ui/row {i:1194}
execute if score @s sack.smooth_quartz_stairs matches 1.. run function sacks:ui/row {i:1195}
execute if score @s sack.smooth_red_sandstone matches 1.. run function sacks:ui/row {i:1196}
execute if score @s sack.smooth_red_sandstone_slab matches 1.. run function sacks:ui/row {i:1197}
execute if score @s sack.smooth_red_sandstone_stairs matches 1.. run function sacks:ui/row {i:1198}
execute if score @s sack.smooth_sandstone matches 1.. run function sacks:ui/row {i:1199}
execute if score @s sack.smooth_sandstone_slab matches 1.. run function sacks:ui/row {i:1200}
execute if score @s sack.smooth_sandstone_stairs matches 1.. run function sacks:ui/row {i:1201}
execute if score @s sack.smooth_stone_slab matches 1.. run function sacks:ui/row {i:1202}
execute if score @s sack.snow_block matches 1.. run function sacks:ui/row {i:1207}
execute if score @s sack.stone_axe matches 1.. run function sacks:ui/row {i:1265}
execute if score @s sack.stone_button matches 1.. run function sacks:ui/row {i:1270}
execute if score @s sack.stone_hoe matches 1.. run function sacks:ui/row {i:1271}
execute if score @s sack.stone_pickaxe matches 1.. run function sacks:ui/row {i:1272}
execute if score @s sack.stone_pressure_plate matches 1.. run function sacks:ui/row {i:1273}
execute if score @s sack.stone_shovel matches 1.. run function sacks:ui/row {i:1274}
execute if score @s sack.stone_slab matches 1.. run function sacks:ui/row {i:1275}
execute if score @s sack.stone_spear matches 1.. run function sacks:ui/row {i:1276}
execute if score @s sack.stone_stairs matches 1.. run function sacks:ui/row {i:1277}
execute if score @s sack.stone_sword matches 1.. run function sacks:ui/row {i:1278}
execute if score @s sack.stonecutter matches 1.. run function sacks:ui/row {i:1279}
execute if score @s sack.tuff_slab matches 1.. run function sacks:ui/row {i:1352}
execute if score @s sack.tuff_stairs matches 1.. run function sacks:ui/row {i:1353}
execute if score @s sack.tuff_wall matches 1.. run function sacks:ui/row {i:1354}
execute if score @s sack.waxed_chiseled_copper matches 1.. run function sacks:ui/row {i:1370}
execute if score @s sack.waxed_copper_bars matches 1.. run function sacks:ui/row {i:1371}
execute if score @s sack.waxed_copper_block matches 1.. run function sacks:ui/row {i:1372}
execute if score @s sack.waxed_copper_bulb matches 1.. run function sacks:ui/row {i:1373}
execute if score @s sack.waxed_copper_chain matches 1.. run function sacks:ui/row {i:1374}
execute if score @s sack.waxed_copper_chest matches 1.. run function sacks:ui/row {i:1375}
execute if score @s sack.waxed_copper_door matches 1.. run function sacks:ui/row {i:1376}
execute if score @s sack.waxed_copper_golem_statue matches 1.. run function sacks:ui/row {i:1377}
execute if score @s sack.waxed_copper_grate matches 1.. run function sacks:ui/row {i:1378}
execute if score @s sack.waxed_copper_lantern matches 1.. run function sacks:ui/row {i:1379}
execute if score @s sack.waxed_copper_trapdoor matches 1.. run function sacks:ui/row {i:1380}
execute if score @s sack.waxed_cut_copper matches 1.. run function sacks:ui/row {i:1381}
execute if score @s sack.waxed_cut_copper_slab matches 1.. run function sacks:ui/row {i:1382}
execute if score @s sack.waxed_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1383}
execute if score @s sack.waxed_exposed_chiseled_copper matches 1.. run function sacks:ui/row {i:1384}
execute if score @s sack.waxed_exposed_copper matches 1.. run function sacks:ui/row {i:1385}
execute if score @s sack.waxed_exposed_copper_bars matches 1.. run function sacks:ui/row {i:1386}
execute if score @s sack.waxed_exposed_copper_bulb matches 1.. run function sacks:ui/row {i:1387}
execute if score @s sack.waxed_exposed_copper_chain matches 1.. run function sacks:ui/row {i:1388}
execute if score @s sack.waxed_exposed_copper_chest matches 1.. run function sacks:ui/row {i:1389}
execute if score @s sack.waxed_exposed_copper_door matches 1.. run function sacks:ui/row {i:1390}
execute if score @s sack.waxed_exposed_copper_golem_statue matches 1.. run function sacks:ui/row {i:1391}
execute if score @s sack.waxed_exposed_copper_grate matches 1.. run function sacks:ui/row {i:1392}
execute if score @s sack.waxed_exposed_copper_lantern matches 1.. run function sacks:ui/row {i:1393}
execute if score @s sack.waxed_exposed_copper_trapdoor matches 1.. run function sacks:ui/row {i:1394}
execute if score @s sack.waxed_exposed_cut_copper matches 1.. run function sacks:ui/row {i:1395}
execute if score @s sack.waxed_exposed_cut_copper_slab matches 1.. run function sacks:ui/row {i:1396}
execute if score @s sack.waxed_exposed_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1397}
execute if score @s sack.waxed_oxidized_chiseled_copper matches 1.. run function sacks:ui/row {i:1400}
execute if score @s sack.waxed_oxidized_copper matches 1.. run function sacks:ui/row {i:1401}
execute if score @s sack.waxed_oxidized_copper_bars matches 1.. run function sacks:ui/row {i:1402}
execute if score @s sack.waxed_oxidized_copper_bulb matches 1.. run function sacks:ui/row {i:1403}
execute if score @s sack.waxed_oxidized_copper_chain matches 1.. run function sacks:ui/row {i:1404}
execute if score @s sack.waxed_oxidized_copper_chest matches 1.. run function sacks:ui/row {i:1405}
execute if score @s sack.waxed_oxidized_copper_door matches 1.. run function sacks:ui/row {i:1406}
execute if score @s sack.waxed_oxidized_copper_golem_statue matches 1.. run function sacks:ui/row {i:1407}
execute if score @s sack.waxed_oxidized_copper_grate matches 1.. run function sacks:ui/row {i:1408}
execute if score @s sack.waxed_oxidized_copper_lantern matches 1.. run function sacks:ui/row {i:1409}
execute if score @s sack.waxed_oxidized_copper_trapdoor matches 1.. run function sacks:ui/row {i:1410}
execute if score @s sack.waxed_oxidized_cut_copper matches 1.. run function sacks:ui/row {i:1411}
execute if score @s sack.waxed_oxidized_cut_copper_slab matches 1.. run function sacks:ui/row {i:1412}
execute if score @s sack.waxed_oxidized_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1413}
execute if score @s sack.waxed_weathered_chiseled_copper matches 1.. run function sacks:ui/row {i:1415}
execute if score @s sack.waxed_weathered_copper matches 1.. run function sacks:ui/row {i:1416}
execute if score @s sack.waxed_weathered_copper_bars matches 1.. run function sacks:ui/row {i:1417}
execute if score @s sack.waxed_weathered_copper_bulb matches 1.. run function sacks:ui/row {i:1418}
execute if score @s sack.waxed_weathered_copper_chain matches 1.. run function sacks:ui/row {i:1419}
execute if score @s sack.waxed_weathered_copper_chest matches 1.. run function sacks:ui/row {i:1420}
execute if score @s sack.waxed_weathered_copper_door matches 1.. run function sacks:ui/row {i:1421}
execute if score @s sack.waxed_weathered_copper_golem_statue matches 1.. run function sacks:ui/row {i:1422}
execute if score @s sack.waxed_weathered_copper_grate matches 1.. run function sacks:ui/row {i:1423}
execute if score @s sack.waxed_weathered_copper_lantern matches 1.. run function sacks:ui/row {i:1424}
execute if score @s sack.waxed_weathered_copper_trapdoor matches 1.. run function sacks:ui/row {i:1425}
execute if score @s sack.waxed_weathered_cut_copper matches 1.. run function sacks:ui/row {i:1426}
execute if score @s sack.waxed_weathered_cut_copper_slab matches 1.. run function sacks:ui/row {i:1427}
execute if score @s sack.waxed_weathered_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1428}
execute if score @s sack.weathered_chiseled_copper matches 1.. run function sacks:ui/row {i:1431}
execute if score @s sack.weathered_copper matches 1.. run function sacks:ui/row {i:1432}
execute if score @s sack.weathered_copper_bars matches 1.. run function sacks:ui/row {i:1433}
execute if score @s sack.weathered_copper_bulb matches 1.. run function sacks:ui/row {i:1434}
execute if score @s sack.weathered_copper_chain matches 1.. run function sacks:ui/row {i:1435}
execute if score @s sack.weathered_copper_chest matches 1.. run function sacks:ui/row {i:1436}
execute if score @s sack.weathered_copper_door matches 1.. run function sacks:ui/row {i:1437}
execute if score @s sack.weathered_copper_golem_statue matches 1.. run function sacks:ui/row {i:1438}
execute if score @s sack.weathered_copper_grate matches 1.. run function sacks:ui/row {i:1439}
execute if score @s sack.weathered_copper_lantern matches 1.. run function sacks:ui/row {i:1440}
execute if score @s sack.weathered_copper_trapdoor matches 1.. run function sacks:ui/row {i:1441}
execute if score @s sack.weathered_cut_copper matches 1.. run function sacks:ui/row {i:1442}
execute if score @s sack.weathered_cut_copper_slab matches 1.. run function sacks:ui/row {i:1443}
execute if score @s sack.weathered_cut_copper_stairs matches 1.. run function sacks:ui/row {i:1444}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Vault","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 4"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
