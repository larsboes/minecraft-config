function skyblock:quests/sync
execute if score @s sq.crook matches 1.. run function skyblock:quests/had/crook
execute if score @s sq.dirt matches 1.. run function skyblock:quests/had/dirt
execute if score @s sq.stone matches 1.. run function skyblock:quests/had/stone
execute if score @s sq.furnace matches 1.. run function skyblock:quests/had/furnace
execute if score @s sq.hammer matches 1.. run function skyblock:quests/had/hammer
execute if score @s sq.sieve matches 1.. run function skyblock:quests/had/sieve
execute if score @s sq.bread matches 1.. run function skyblock:quests/had/bread
execute if score @s sq.leather matches 1.. run function skyblock:quests/had/leather
execute if score @s sq.iron matches 1.. run function skyblock:quests/had/iron
execute if score @s sq.backpack matches 1.. run function skyblock:quests/had/backpack
execute if score @s sq.copper matches 1.. run function skyblock:quests/had/copper
execute if score @s sq.silk matches 1.. run function skyblock:quests/had/silk
execute if score @s sq.feather matches 1.. run function skyblock:quests/had/feather
execute if score @s sq.iron_crook matches 1.. run function skyblock:quests/had/iron_crook
execute if score @s sq.pot matches 1.. run function skyblock:quests/had/pot
execute if score @s sq.island matches 1.. run function skyblock:quests/had/island
execute if score @s sq.travel matches 1.. run function skyblock:quests/had/travel
execute if score @s sq.soil matches 1.. run function skyblock:quests/had/soil
execute if score @s sq.paper matches 1.. run function skyblock:quests/had/paper
execute if score @s sq.osmium matches 1.. run function skyblock:quests/had/osmium
execute if score @s sq.obsidian matches 1.. run function skyblock:quests/had/obsidian
execute if score @s sq.bigger_chest matches 1.. run function skyblock:quests/had/bigger_chest
execute if score @s sq.terminal matches 1.. run function skyblock:quests/had/terminal
execute if score @s sq.cables matches 1.. run function skyblock:quests/had/cables
execute if score @s sq.crafting_terminal matches 1.. run function skyblock:quests/had/crafting_terminal
execute if score @s sq.pickup matches 1.. run function skyblock:quests/had/pickup
execute if score @s sq.auto_hammer matches 1.. run function skyblock:quests/had/auto_hammer
execute if score @s sq.auto_sieve matches 1.. run function skyblock:quests/had/auto_sieve
execute if score @s sq.power matches 1.. run function skyblock:quests/had/power
execute if score @s sq.infuser matches 1.. run function skyblock:quests/had/infuser
execute if score @s sq.steel matches 1.. run function skyblock:quests/had/steel
execute if score @s sq.cable matches 1.. run function skyblock:quests/had/cable
execute if score @s sq.enrichment matches 1.. run function skyblock:quests/had/enrichment
execute if score @s sq.crusher matches 1.. run function skyblock:quests/had/crusher
execute if score @s sq.battery matches 1.. run function skyblock:quests/had/battery
execute if score @s sq.certus matches 1.. run function skyblock:quests/had/certus
execute if score @s sq.cube matches 1.. run function skyblock:quests/had/cube
execute if score @s sq.inscriber matches 1.. run function skyblock:quests/had/inscriber
execute if score @s sq.controller matches 1.. run function skyblock:quests/had/controller
execute if score @s sq.drive matches 1.. run function skyblock:quests/had/drive
execute if score @s sq.cell_4k matches 1.. run function skyblock:quests/had/cell_4k
execute if score @s sq.autocraft matches 1.. run function skyblock:quests/had/autocraft
execute if score @s sq.glow matches 1.. run function skyblock:quests/had/glow
execute if score @s sq.amethyst matches 1.. run function skyblock:quests/had/amethyst
execute if score @s sq.prismarine matches 1.. run function skyblock:quests/had/prismarine
execute if score @s sq.diamond matches 1.. run function skyblock:quests/had/diamond
execute if score @s sq.diamond_hammer matches 1.. run function skyblock:quests/had/diamond_hammer
execute if score @s sq.emerald matches 1.. run function skyblock:quests/had/emerald
execute if score @s sq.experience matches 1.. run function skyblock:quests/had/experience
execute if score @s sq.netherite matches 1.. run function skyblock:quests/had/netherite
execute if score @s sq.ender matches 1.. run function skyblock:quests/had/ender
execute if score @s sq.magnet matches 1.. run function skyblock:quests/had/magnet
execute if score @s sq.wireless matches 1.. run function skyblock:quests/had/wireless
execute if score @s sq.eye matches 1.. run function skyblock:quests/had/eye
execute if score @s sq.nether matches 1.. run function skyblock:quests/had/nether
execute if score @s sq.living_soil matches 1.. run function skyblock:quests/had/living_soil
execute if score @s sq.end_gate matches 1.. run function skyblock:quests/had/end_gate
execute if score @s sq.end matches 1.. run function skyblock:quests/had/end
execute if score @s sq.wings matches 1.. run function skyblock:quests/had/wings
execute if score @s sq.earth_core matches 1.. run function skyblock:quests/had/earth_core
execute if score @s sq.life_core matches 1.. run function skyblock:quests/had/life_core
execute if score @s sq.machine_core matches 1.. run function skyblock:quests/had/machine_core
execute if score @s sq.heart matches 1.. run function skyblock:quests/had/heart
execute if items entity @s container.* minecraft:stick run advancement grant @s only skyblock:had/minecraft/stick
execute if items entity @s container.* sky_trees:crook run advancement grant @s only skyblock:had/sky_trees/crook
execute if items entity @s container.* minecraft:dirt run advancement grant @s only skyblock:had/minecraft/dirt
execute if items entity @s container.* sky_trees:stone_sapling run advancement grant @s only skyblock:had/sky_trees/stone_sapling
execute if items entity @s container.* minecraft:cobblestone run advancement grant @s only skyblock:had/minecraft/cobblestone
execute if items entity @s container.* minecraft:furnace run advancement grant @s only skyblock:had/minecraft/furnace
execute if items entity @s container.* sky_trees:stone_hammer run advancement grant @s only skyblock:had/sky_trees/stone_hammer
execute if items entity @s container.* sky_trees:sieve run advancement grant @s only skyblock:had/sky_trees/sieve
execute if items entity @s container.* minecraft:wheat_seeds run advancement grant @s only skyblock:had/minecraft/wheat_seeds
execute if items entity @s container.* minecraft:wheat run advancement grant @s only skyblock:had/minecraft/wheat
execute if items entity @s container.* minecraft:bread run advancement grant @s only skyblock:had/minecraft/bread
execute if items entity @s container.* sky_trees:leather_sapling run advancement grant @s only skyblock:had/sky_trees/leather_sapling
execute if items entity @s container.* minecraft:leather run advancement grant @s only skyblock:had/minecraft/leather
execute if items entity @s container.* sky_trees:iron_sapling run advancement grant @s only skyblock:had/sky_trees/iron_sapling
execute if items entity @s container.* minecraft:raw_iron run advancement grant @s only skyblock:had/minecraft/raw_iron
execute if items entity @s container.* minecraft:string run advancement grant @s only skyblock:had/minecraft/string
execute if items entity @s container.* sophisticatedbackpacks:backpack run advancement grant @s only skyblock:had/sophisticatedbackpacks/backpack
execute if items entity @s container.* sky_trees:copper_sapling run advancement grant @s only skyblock:had/sky_trees/copper_sapling
execute if items entity @s container.* minecraft:raw_copper run advancement grant @s only skyblock:had/minecraft/raw_copper
execute if items entity @s container.* sky_trees:string_sapling run advancement grant @s only skyblock:had/sky_trees/string_sapling
execute if items entity @s container.* sky_trees:feather_sapling run advancement grant @s only skyblock:had/sky_trees/feather_sapling
execute if items entity @s container.* minecraft:feather run advancement grant @s only skyblock:had/minecraft/feather
execute if items entity @s container.* minecraft:iron_ingot run advancement grant @s only skyblock:had/minecraft/iron_ingot
execute if items entity @s container.* sky_trees:iron_crook run advancement grant @s only skyblock:had/sky_trees/iron_crook
execute if items entity @s container.* minecraft:sand run advancement grant @s only skyblock:had/minecraft/sand
execute if items entity @s container.* sky_trees:clay_sapling run advancement grant @s only skyblock:had/sky_trees/clay_sapling
execute if items entity @s container.* minecraft:clay_ball run advancement grant @s only skyblock:had/minecraft/clay_ball
execute if items entity @s container.* minecraft:brick run advancement grant @s only skyblock:had/minecraft/brick
execute if items entity @s container.* sky_trees:dirt_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:stone_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:sand_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:clay_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:coal_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:iron_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:copper_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:redstone_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:osmium_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:tin_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:gold_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:lead_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:lapis_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:quartz_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:certus_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:sky_stone_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:diamond_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:fluorite_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:uranium_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:leather_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:bone_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:slime_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:gunpowder_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:obsidian_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:ender_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:blaze_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:string_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:feather_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:glowstone_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:amethyst_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:prismarine_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:emerald_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:netherite_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:experience_pot run advancement grant @s only skyblock:had/sky_trees/dirt_pot
execute if items entity @s container.* sky_trees:bone_sapling run advancement grant @s only skyblock:had/sky_trees/bone_sapling
execute if items entity @s container.* minecraft:bone run advancement grant @s only skyblock:had/minecraft/bone
execute if items entity @s container.* minecraft:bone_block run advancement grant @s only skyblock:had/minecraft/bone_block
execute if items entity @s container.* minecraft:hay_block run advancement grant @s only skyblock:had/minecraft/hay_block
execute if items entity @s container.* sky_trees:meadow_island run advancement grant @s only skyblock:had/sky_trees/meadow_island
execute if items entity @s container.* minecraft:lodestone run advancement grant @s only skyblock:had/minecraft/lodestone
execute if items entity @s container.* minecraft:sugar_cane run advancement grant @s only skyblock:had/minecraft/sugar_cane
execute if items entity @s container.* sky_trees:slime_sapling run advancement grant @s only skyblock:had/sky_trees/slime_sapling
execute if items entity @s container.* minecraft:slime_ball run advancement grant @s only skyblock:had/minecraft/slime_ball
execute if items entity @s container.* sky_trees:rich_soil run advancement grant @s only skyblock:had/sky_trees/rich_soil
execute if items entity @s container.* minecraft:paper run advancement grant @s only skyblock:had/minecraft/paper
execute if items entity @s container.* minecraft:book run advancement grant @s only skyblock:had/minecraft/book
execute if items entity @s container.* sky_trees:osmium_sapling run advancement grant @s only skyblock:had/sky_trees/osmium_sapling
execute if items entity @s container.* mekanism:raw_osmium run advancement grant @s only skyblock:had/mekanism/raw_osmium
execute if items entity @s container.* minecraft:copper_ingot run advancement grant @s only skyblock:had/minecraft/copper_ingot
execute if items entity @s container.* sky_trees:redstone_sapling run advancement grant @s only skyblock:had/sky_trees/redstone_sapling
execute if items entity @s container.* minecraft:redstone run advancement grant @s only skyblock:had/minecraft/redstone
execute if items entity @s container.* sky_trees:lapis_sapling run advancement grant @s only skyblock:had/sky_trees/lapis_sapling
execute if items entity @s container.* minecraft:lapis_lazuli run advancement grant @s only skyblock:had/minecraft/lapis_lazuli
execute if items entity @s container.* minecraft:charcoal run advancement grant @s only skyblock:had/minecraft/charcoal
execute if items entity @s container.* sky_trees:coal_sapling run advancement grant @s only skyblock:had/sky_trees/coal_sapling
execute if items entity @s container.* minecraft:coal run advancement grant @s only skyblock:had/minecraft/coal
execute if items entity @s container.* sky_trees:obsidian_sapling run advancement grant @s only skyblock:had/sky_trees/obsidian_sapling
execute if items entity @s container.* minecraft:obsidian run advancement grant @s only skyblock:had/minecraft/obsidian
execute if items entity @s container.* minecraft:redstone_torch run advancement grant @s only skyblock:had/minecraft/redstone_torch
execute if items entity @s container.* sophisticatedstorage:chest run advancement grant @s only skyblock:had/sophisticatedstorage/chest
execute if items entity @s container.* sophisticatedstorage:basic_to_copper_tier_upgrade run advancement grant @s only skyblock:had/sophisticatedstorage/basic_to_copper_tier_upgrade
execute if items entity @s container.* minecraft:glass run advancement grant @s only skyblock:had/minecraft/glass
execute if items entity @s container.* toms_storage:ts.inventory_connector run advancement grant @s only skyblock:had/toms_storage/ts.inventory_connector
execute if items entity @s container.* toms_storage:ts.storage_terminal run advancement grant @s only skyblock:had/toms_storage/ts.storage_terminal
execute if items entity @s container.* toms_storage:ts.inventory_cable run advancement grant @s only skyblock:had/toms_storage/ts.inventory_cable
execute if items entity @s container.* toms_storage:ts.inventory_cable_connector run advancement grant @s only skyblock:had/toms_storage/ts.inventory_cable_connector
execute if items entity @s container.* toms_storage:ts.crafting_terminal run advancement grant @s only skyblock:had/toms_storage/ts.crafting_terminal
execute if items entity @s container.* minecraft:sticky_piston run advancement grant @s only skyblock:had/minecraft/sticky_piston
execute if items entity @s container.* sophisticatedbackpacks:upgrade_base run advancement grant @s only skyblock:had/sophisticatedbackpacks/upgrade_base
execute if items entity @s container.* sophisticatedbackpacks:pickup_upgrade run advancement grant @s only skyblock:had/sophisticatedbackpacks/pickup_upgrade
execute if items entity @s container.* sky_trees:iron_hammer run advancement grant @s only skyblock:had/sky_trees/iron_hammer
execute if items entity @s container.* minecraft:hopper run advancement grant @s only skyblock:had/minecraft/hopper
execute if items entity @s container.* minecraft:piston run advancement grant @s only skyblock:had/minecraft/piston
execute if items entity @s container.* sky_trees:auto_hammer run advancement grant @s only skyblock:had/sky_trees/auto_hammer
execute if items entity @s container.* sky_trees:auto_sieve run advancement grant @s only skyblock:had/sky_trees/auto_sieve
execute if items entity @s container.* mekanism:ingot_osmium run advancement grant @s only skyblock:had/mekanism/ingot_osmium
execute if items entity @s container.* mekanismgenerators:heat_generator run advancement grant @s only skyblock:had/mekanismgenerators/heat_generator
execute if items entity @s container.* mekanism:metallurgic_infuser run advancement grant @s only skyblock:had/mekanism/metallurgic_infuser
execute if items entity @s container.* mekanism:enriched_iron run advancement grant @s only skyblock:had/mekanism/enriched_iron
execute if items entity @s container.* mekanism:dust_steel run advancement grant @s only skyblock:had/mekanism/dust_steel
execute if items entity @s container.* mekanism:ingot_steel run advancement grant @s only skyblock:had/mekanism/ingot_steel
execute if items entity @s container.* mekanism:basic_universal_cable run advancement grant @s only skyblock:had/mekanism/basic_universal_cable
execute if items entity @s container.* mekanism:alloy_infused run advancement grant @s only skyblock:had/mekanism/alloy_infused
execute if items entity @s container.* mekanism:basic_control_circuit run advancement grant @s only skyblock:had/mekanism/basic_control_circuit
execute if items entity @s container.* mekanism:steel_casing run advancement grant @s only skyblock:had/mekanism/steel_casing
execute if items entity @s container.* mekanism:enrichment_chamber run advancement grant @s only skyblock:had/mekanism/enrichment_chamber
execute if items entity @s container.* mekanism:crusher run advancement grant @s only skyblock:had/mekanism/crusher
execute if items entity @s container.* mekanism:basic_energy_cube run advancement grant @s only skyblock:had/mekanism/basic_energy_cube
execute if items entity @s container.* sky_trees:sand_sapling run advancement grant @s only skyblock:had/sky_trees/sand_sapling
execute if items entity @s container.* sky_trees:gold_sapling run advancement grant @s only skyblock:had/sky_trees/gold_sapling
execute if items entity @s container.* minecraft:raw_gold run advancement grant @s only skyblock:had/minecraft/raw_gold
execute if items entity @s container.* minecraft:gold_ingot run advancement grant @s only skyblock:had/minecraft/gold_ingot
execute if items entity @s container.* sky_trees:quartz_sapling run advancement grant @s only skyblock:had/sky_trees/quartz_sapling
execute if items entity @s container.* minecraft:quartz run advancement grant @s only skyblock:had/minecraft/quartz
execute if items entity @s container.* sky_trees:certus_sapling run advancement grant @s only skyblock:had/sky_trees/certus_sapling
execute if items entity @s container.* ae2:certus_quartz_crystal run advancement grant @s only skyblock:had/ae2/certus_quartz_crystal
execute if items entity @s container.* sky_trees:sky_stone_sapling run advancement grant @s only skyblock:had/sky_trees/sky_stone_sapling
execute if items entity @s container.* ae2:sky_stone_block run advancement grant @s only skyblock:had/ae2/sky_stone_block
execute if items entity @s container.* minecraft:diamond run advancement grant @s only skyblock:had/minecraft/diamond
execute if items entity @s container.* ae2:mysterious_cube run advancement grant @s only skyblock:had/ae2/mysterious_cube
execute if items entity @s container.* ae2:logic_processor_press run advancement grant @s only skyblock:had/ae2/logic_processor_press
execute if items entity @s container.* ae2:inscriber run advancement grant @s only skyblock:had/ae2/inscriber
execute if items entity @s container.* ae2:certus_quartz_dust run advancement grant @s only skyblock:had/ae2/certus_quartz_dust
execute if items entity @s container.* ae2:silicon run advancement grant @s only skyblock:had/ae2/silicon
execute if items entity @s container.* ae2:printed_silicon run advancement grant @s only skyblock:had/ae2/printed_silicon
execute if items entity @s container.* ae2:printed_logic_processor run advancement grant @s only skyblock:had/ae2/printed_logic_processor
execute if items entity @s container.* ae2:logic_processor run advancement grant @s only skyblock:had/ae2/logic_processor
execute if items entity @s container.* ae2:charger run advancement grant @s only skyblock:had/ae2/charger
execute if items entity @s container.* ae2:charged_certus_quartz_crystal run advancement grant @s only skyblock:had/ae2/charged_certus_quartz_crystal
execute if items entity @s container.* ae2:fluix_crystal run advancement grant @s only skyblock:had/ae2/fluix_crystal
execute if items entity @s container.* ae2:engineering_processor run advancement grant @s only skyblock:had/ae2/engineering_processor
execute if items entity @s container.* ae2:smooth_sky_stone_block run advancement grant @s only skyblock:had/ae2/smooth_sky_stone_block
execute if items entity @s container.* ae2:controller run advancement grant @s only skyblock:had/ae2/controller
execute if items entity @s container.* ae2:quartz_glass run advancement grant @s only skyblock:had/ae2/quartz_glass
execute if items entity @s container.* ae2:energy_acceptor run advancement grant @s only skyblock:had/ae2/energy_acceptor
execute if items entity @s container.* ae2:fluix_glass_cable run advancement grant @s only skyblock:had/ae2/fluix_glass_cable
execute if items entity @s container.* ae2:drive run advancement grant @s only skyblock:had/ae2/drive
execute if items entity @s container.* ae2:cell_component_1k run advancement grant @s only skyblock:had/ae2/cell_component_1k
execute if items entity @s container.* ae2:item_storage_cell_1k run advancement grant @s only skyblock:had/ae2/item_storage_cell_1k
execute if items entity @s container.* ae2:formation_core run advancement grant @s only skyblock:had/ae2/formation_core
execute if items entity @s container.* ae2:annihilation_core run advancement grant @s only skyblock:had/ae2/annihilation_core
execute if items entity @s container.* ae2:terminal run advancement grant @s only skyblock:had/ae2/terminal
execute if items entity @s container.* ae2:cell_component_4k run advancement grant @s only skyblock:had/ae2/cell_component_4k
execute if items entity @s container.* ae2:item_storage_cell_4k run advancement grant @s only skyblock:had/ae2/item_storage_cell_4k
execute if items entity @s container.* ae2:calculation_processor run advancement grant @s only skyblock:had/ae2/calculation_processor
execute if items entity @s container.* ae2:pattern_provider run advancement grant @s only skyblock:had/ae2/pattern_provider
execute if items entity @s container.* ae2:molecular_assembler run advancement grant @s only skyblock:had/ae2/molecular_assembler
execute if items entity @s container.* ae2:crafting_unit run advancement grant @s only skyblock:had/ae2/crafting_unit
execute if items entity @s container.* ae2:1k_crafting_storage run advancement grant @s only skyblock:had/ae2/1k_crafting_storage
execute if items entity @s container.* ae2:pattern_encoding_terminal run advancement grant @s only skyblock:had/ae2/pattern_encoding_terminal
execute if items entity @s container.* ae2:blank_pattern run advancement grant @s only skyblock:had/ae2/blank_pattern
execute if items entity @s container.* sky_trees:glowstone_sapling run advancement grant @s only skyblock:had/sky_trees/glowstone_sapling
execute if items entity @s container.* minecraft:glowstone_dust run advancement grant @s only skyblock:had/minecraft/glowstone_dust
execute if items entity @s container.* sky_trees:amethyst_sapling run advancement grant @s only skyblock:had/sky_trees/amethyst_sapling
execute if items entity @s container.* minecraft:amethyst_shard run advancement grant @s only skyblock:had/minecraft/amethyst_shard
execute if items entity @s container.* sky_trees:prismarine_sapling run advancement grant @s only skyblock:had/sky_trees/prismarine_sapling
execute if items entity @s container.* minecraft:prismarine_shard run advancement grant @s only skyblock:had/minecraft/prismarine_shard
execute if items entity @s container.* minecraft:lapis_block run advancement grant @s only skyblock:had/minecraft/lapis_block
execute if items entity @s container.* sky_trees:diamond_sapling run advancement grant @s only skyblock:had/sky_trees/diamond_sapling
execute if items entity @s container.* sky_trees:diamond_hammer run advancement grant @s only skyblock:had/sky_trees/diamond_hammer
execute if items entity @s container.* sky_trees:emerald_sapling run advancement grant @s only skyblock:had/sky_trees/emerald_sapling
execute if items entity @s container.* minecraft:emerald run advancement grant @s only skyblock:had/minecraft/emerald
execute if items entity @s container.* sky_trees:experience_sapling run advancement grant @s only skyblock:had/sky_trees/experience_sapling
execute if items entity @s container.* minecraft:experience_bottle run advancement grant @s only skyblock:had/minecraft/experience_bottle
execute if items entity @s container.* sky_trees:netherite_sapling run advancement grant @s only skyblock:had/sky_trees/netherite_sapling
execute if items entity @s container.* minecraft:netherite_scrap run advancement grant @s only skyblock:had/minecraft/netherite_scrap
execute if items entity @s container.* minecraft:netherite_ingot run advancement grant @s only skyblock:had/minecraft/netherite_ingot
execute if items entity @s container.* sky_trees:ender_sapling run advancement grant @s only skyblock:had/sky_trees/ender_sapling
execute if items entity @s container.* minecraft:ender_pearl run advancement grant @s only skyblock:had/minecraft/ender_pearl
execute if items entity @s container.* sophisticatedbackpacks:magnet_upgrade run advancement grant @s only skyblock:had/sophisticatedbackpacks/magnet_upgrade
execute if items entity @s container.* minecraft:spyglass run advancement grant @s only skyblock:had/minecraft/spyglass
execute if items entity @s container.* toms_storage:ts.wireless_terminal run advancement grant @s only skyblock:had/toms_storage/ts.wireless_terminal
execute if items entity @s container.* minecraft:flint run advancement grant @s only skyblock:had/minecraft/flint
execute if items entity @s container.* sky_trees:gunpowder_sapling run advancement grant @s only skyblock:had/sky_trees/gunpowder_sapling
execute if items entity @s container.* minecraft:gunpowder run advancement grant @s only skyblock:had/minecraft/gunpowder
execute if items entity @s container.* sky_trees:blaze_sapling run advancement grant @s only skyblock:had/sky_trees/blaze_sapling
execute if items entity @s container.* minecraft:blaze_rod run advancement grant @s only skyblock:had/minecraft/blaze_rod
execute if items entity @s container.* minecraft:ender_eye run advancement grant @s only skyblock:had/minecraft/ender_eye
execute if items entity @s container.* minecraft:flint_and_steel run advancement grant @s only skyblock:had/minecraft/flint_and_steel
execute if items entity @s container.* minecraft:netherrack run advancement grant @s only skyblock:had/minecraft/netherrack
execute if items entity @s container.* minecraft:glowstone run advancement grant @s only skyblock:had/minecraft/glowstone
execute if items entity @s container.* sky_trees:living_soil run advancement grant @s only skyblock:had/sky_trees/living_soil
execute if items entity @s container.* minecraft:diamond_block run advancement grant @s only skyblock:had/minecraft/diamond_block
execute if items entity @s container.* sky_trees:end_gate run advancement grant @s only skyblock:had/sky_trees/end_gate
execute if items entity @s container.* minecraft:end_stone run advancement grant @s only skyblock:had/minecraft/end_stone
execute if items entity @s container.* minecraft:elytra run advancement grant @s only skyblock:had/minecraft/elytra
execute if items entity @s container.* minecraft:coal_block run advancement grant @s only skyblock:had/minecraft/coal_block
execute if items entity @s container.* minecraft:iron_block run advancement grant @s only skyblock:had/minecraft/iron_block
execute if items entity @s container.* minecraft:copper_block run advancement grant @s only skyblock:had/minecraft/copper_block
execute if items entity @s container.* minecraft:gold_block run advancement grant @s only skyblock:had/minecraft/gold_block
execute if items entity @s container.* minecraft:redstone_block run advancement grant @s only skyblock:had/minecraft/redstone_block
execute if items entity @s container.* minecraft:quartz_block run advancement grant @s only skyblock:had/minecraft/quartz_block
execute if items entity @s container.* minecraft:bricks run advancement grant @s only skyblock:had/minecraft/bricks
execute if items entity @s container.* sky_trees:earth_core run advancement grant @s only skyblock:had/sky_trees/earth_core
execute if items entity @s container.* minecraft:slime_block run advancement grant @s only skyblock:had/minecraft/slime_block
execute if items entity @s container.* minecraft:tnt run advancement grant @s only skyblock:had/minecraft/tnt
execute if items entity @s container.* sky_trees:life_core run advancement grant @s only skyblock:had/sky_trees/life_core
execute if items entity @s container.* sky_trees:tin_sapling run advancement grant @s only skyblock:had/sky_trees/tin_sapling
execute if items entity @s container.* mekanism:raw_tin run advancement grant @s only skyblock:had/mekanism/raw_tin
execute if items entity @s container.* sky_trees:lead_sapling run advancement grant @s only skyblock:had/sky_trees/lead_sapling
execute if items entity @s container.* mekanism:raw_lead run advancement grant @s only skyblock:had/mekanism/raw_lead
execute if items entity @s container.* sky_trees:fluorite_sapling run advancement grant @s only skyblock:had/sky_trees/fluorite_sapling
execute if items entity @s container.* mekanism:fluorite_gem run advancement grant @s only skyblock:had/mekanism/fluorite_gem
execute if items entity @s container.* sky_trees:uranium_sapling run advancement grant @s only skyblock:had/sky_trees/uranium_sapling
execute if items entity @s container.* mekanism:raw_uranium run advancement grant @s only skyblock:had/mekanism/raw_uranium
execute if items entity @s container.* mekanism:block_osmium run advancement grant @s only skyblock:had/mekanism/block_osmium
execute if items entity @s container.* mekanism:block_tin run advancement grant @s only skyblock:had/mekanism/block_tin
execute if items entity @s container.* mekanism:block_lead run advancement grant @s only skyblock:had/mekanism/block_lead
execute if items entity @s container.* mekanism:block_uranium run advancement grant @s only skyblock:had/mekanism/block_uranium
execute if items entity @s container.* mekanism:ultimate_control_circuit run advancement grant @s only skyblock:had/mekanism/ultimate_control_circuit
execute if items entity @s container.* mekanism:block_fluorite run advancement grant @s only skyblock:had/mekanism/block_fluorite
execute if items entity @s container.* mekanism:block_steel run advancement grant @s only skyblock:had/mekanism/block_steel
execute if items entity @s container.* ae2:fluix_block run advancement grant @s only skyblock:had/ae2/fluix_block
execute if items entity @s container.* ae2:64k_crafting_storage run advancement grant @s only skyblock:had/ae2/64k_crafting_storage
execute if items entity @s container.* sky_trees:machine_core run advancement grant @s only skyblock:had/sky_trees/machine_core
execute if items entity @s container.* minecraft:nether_star run advancement grant @s only skyblock:had/minecraft/nether_star
execute if items entity @s container.* minecraft:dragon_breath run advancement grant @s only skyblock:had/minecraft/dragon_breath
execute if items entity @s container.* sky_trees:heart_of_the_sky run advancement grant @s only skyblock:had/sky_trees/heart_of_the_sky
function skyblock:quests/goal
