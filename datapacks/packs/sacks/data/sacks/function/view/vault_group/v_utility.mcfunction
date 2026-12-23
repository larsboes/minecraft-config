# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 67
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"block/crafting_table_front"},{"text":" Workstations & Storage","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players set #pt sacks.calc 0
scoreboard players operation #pt sacks.calc += @s sack.abandoned_camp_map
scoreboard players operation #pt sacks.calc += @s sack.anvil
scoreboard players operation #pt sacks.calc += @s sack.armor_stand
scoreboard players operation #pt sacks.calc += @s sack.barrel
scoreboard players operation #pt sacks.calc += @s sack.beacon
scoreboard players operation #pt sacks.calc += @s sack.bell
scoreboard players operation #pt sacks.calc += @s sack.blast_furnace
scoreboard players operation #pt sacks.calc += @s sack.book
scoreboard players operation #pt sacks.calc += @s sack.bookshelf
scoreboard players operation #pt sacks.calc += @s sack.brewing_stand
scoreboard players operation #pt sacks.calc += @s sack.black_bundle
scoreboard players operation #pt sacks.calc += @s sack.blue_bundle
scoreboard players operation #pt sacks.calc += @s sack.brown_bundle
scoreboard players operation #pt sacks.calc += @s sack.bundle
scoreboard players operation #pt sacks.calc += @s sack.cyan_bundle
scoreboard players operation #pt sacks.calc += @s sack.gray_bundle
scoreboard players operation #pt sacks.calc += @s sack.green_bundle
scoreboard players operation #pt sacks.calc += @s sack.light_blue_bundle
scoreboard players operation #pt sacks.calc += @s sack.light_gray_bundle
scoreboard players operation #pt sacks.calc += @s sack.lime_bundle
scoreboard players operation #pt sacks.calc += @s sack.magenta_bundle
scoreboard players operation #pt sacks.calc += @s sack.orange_bundle
scoreboard players operation #pt sacks.calc += @s sack.pink_bundle
scoreboard players operation #pt sacks.calc += @s sack.purple_bundle
scoreboard players operation #pt sacks.calc += @s sack.red_bundle
scoreboard players operation #pt sacks.calc += @s sack.white_bundle
scoreboard players operation #pt sacks.calc += @s sack.yellow_bundle
scoreboard players operation #pt sacks.calc += @s sack.buried_ancient_city_map
scoreboard players operation #pt sacks.calc += @s sack.buried_mineshaft_map
scoreboard players operation #pt sacks.calc += @s sack.buried_treasure_map
scoreboard players operation #pt sacks.calc += @s sack.buried_trial_chambers_map
scoreboard players operation #pt sacks.calc += @s sack.cartography_table
scoreboard players operation #pt sacks.calc += @s sack.cauldron
scoreboard players operation #pt sacks.calc += @s sack.chain_command_block
scoreboard players operation #pt sacks.calc += @s sack.chainmail_boots
scoreboard players operation #pt sacks.calc += @s sack.chainmail_chestplate
scoreboard players operation #pt sacks.calc += @s sack.chainmail_helmet
scoreboard players operation #pt sacks.calc += @s sack.chainmail_leggings
scoreboard players operation #pt sacks.calc += @s sack.chest
scoreboard players operation #pt sacks.calc += @s sack.chipped_anvil
scoreboard players operation #pt sacks.calc += @s sack.composter
scoreboard players operation #pt sacks.calc += @s sack.conduit
scoreboard players operation #pt sacks.calc += @s sack.crafting_table
scoreboard players operation #pt sacks.calc += @s sack.damaged_anvil
scoreboard players operation #pt sacks.calc += @s sack.decorated_pot
scoreboard players operation #pt sacks.calc += @s sack.desert_pyramid_map
scoreboard players operation #pt sacks.calc += @s sack.desert_village_map
scoreboard players operation #pt sacks.calc += @s sack.diamond_chestplate
scoreboard players operation #pt sacks.calc += @s sack.enchanted_book
scoreboard players operation #pt sacks.calc += @s sack.enchanting_table
scoreboard players operation #pt sacks.calc += @s sack.ender_chest
scoreboard players operation #pt sacks.calc += @s sack.filled_map
scoreboard players operation #pt sacks.calc += @s sack.fletching_table
scoreboard players operation #pt sacks.calc += @s sack.flower_pot
scoreboard players operation #pt sacks.calc += @s sack.furnace
scoreboard players operation #pt sacks.calc += @s sack.glow_item_frame
scoreboard players operation #pt sacks.calc += @s sack.golden_chestplate
scoreboard players operation #pt sacks.calc += @s sack.iron_bars
scoreboard players operation #pt sacks.calc += @s sack.iron_chain
scoreboard players operation #pt sacks.calc += @s sack.iron_chestplate
scoreboard players operation #pt sacks.calc += @s sack.item_frame
scoreboard players operation #pt sacks.calc += @s sack.jukebox
scoreboard players operation #pt sacks.calc += @s sack.ladder
scoreboard players operation #pt sacks.calc += @s sack.lead
scoreboard players operation #pt sacks.calc += @s sack.leather_chestplate
scoreboard players operation #pt sacks.calc += @s sack.lectern
scoreboard players operation #pt sacks.calc += @s sack.loom
scoreboard players operation #pt sacks.calc += @s sack.map
scoreboard players operation #pt sacks.calc += @s sack.name_tag
scoreboard players operation #pt sacks.calc += @s sack.netherite_chestplate
scoreboard players operation #pt sacks.calc += @s sack.ocean_monument_map
scoreboard players operation #pt sacks.calc += @s sack.painting
scoreboard players operation #pt sacks.calc += @s sack.paper
scoreboard players operation #pt sacks.calc += @s sack.plains_village_map
scoreboard players operation #pt sacks.calc += @s sack.jungle_pyramid_map
scoreboard players operation #pt sacks.calc += @s sack.respawn_anchor
scoreboard players operation #pt sacks.calc += @s sack.savanna_village_map
scoreboard players operation #pt sacks.calc += @s sack.scaffolding
scoreboard players operation #pt sacks.calc += @s sack.smithing_table
scoreboard players operation #pt sacks.calc += @s sack.smoker
scoreboard players operation #pt sacks.calc += @s sack.snowy_village_map
scoreboard players operation #pt sacks.calc += @s sack.swamp_hut_map
scoreboard players operation #pt sacks.calc += @s sack.taiga_village_map
scoreboard players operation #pt sacks.calc += @s sack.warm_ocean_ruins_map
scoreboard players operation #pt sacks.calc += @s sack.woodland_mansion_map
scoreboard players operation #pt sacks.calc += @s sack.writable_book
scoreboard players operation #pt sacks.calc += @s sack.written_book
scoreboard players operation #v sacks.calc = #pt sacks.calc
function sacks:fmt
data modify storage sacks:arg total set from storage sacks:fmt out
execute if score #pt sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored here yet. Store everything or Import fills it.","color":"gray"},"width":300}
execute if score #pt sacks.calc matches 1.. run function sacks:ui/part/vault_group_status/v_utility with storage sacks:arg
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
execute if score @s sack.abandoned_camp_map matches 1.. run function sacks:ui/row {i:109}
execute if score @s sack.anvil matches 1.. run function sacks:ui/row {i:119}
execute if score @s sack.armor_stand matches 1.. run function sacks:ui/row {i:122}
execute if score @s sack.barrel matches 1.. run function sacks:ui/row {i:145}
execute if score @s sack.beacon matches 1.. run function sacks:ui/row {i:146}
execute if score @s sack.bell matches 1.. run function sacks:ui/row {i:167}
execute if score @s sack.blast_furnace matches 1.. run function sacks:ui/row {i:173}
execute if score @s sack.book matches 1.. run function sacks:ui/row {i:187}
execute if score @s sack.bookshelf matches 1.. run function sacks:ui/row {i:188}
execute if score @s sack.brewing_stand matches 1.. run function sacks:ui/row {i:198}
execute if score @s sack.black_bundle matches 1.. run function sacks:ui/row {i:208}
execute if score @s sack.blue_bundle matches 1.. run function sacks:ui/row {i:209}
execute if score @s sack.brown_bundle matches 1.. run function sacks:ui/row {i:210}
execute if score @s sack.bundle matches 1.. run function sacks:ui/row {i:211}
execute if score @s sack.cyan_bundle matches 1.. run function sacks:ui/row {i:212}
execute if score @s sack.gray_bundle matches 1.. run function sacks:ui/row {i:213}
execute if score @s sack.green_bundle matches 1.. run function sacks:ui/row {i:214}
execute if score @s sack.light_blue_bundle matches 1.. run function sacks:ui/row {i:215}
execute if score @s sack.light_gray_bundle matches 1.. run function sacks:ui/row {i:216}
execute if score @s sack.lime_bundle matches 1.. run function sacks:ui/row {i:217}
execute if score @s sack.magenta_bundle matches 1.. run function sacks:ui/row {i:218}
execute if score @s sack.orange_bundle matches 1.. run function sacks:ui/row {i:219}
execute if score @s sack.pink_bundle matches 1.. run function sacks:ui/row {i:220}
execute if score @s sack.purple_bundle matches 1.. run function sacks:ui/row {i:221}
execute if score @s sack.red_bundle matches 1.. run function sacks:ui/row {i:222}
execute if score @s sack.white_bundle matches 1.. run function sacks:ui/row {i:223}
execute if score @s sack.yellow_bundle matches 1.. run function sacks:ui/row {i:224}
execute if score @s sack.buried_ancient_city_map matches 1.. run function sacks:ui/row {i:225}
execute if score @s sack.buried_mineshaft_map matches 1.. run function sacks:ui/row {i:226}
execute if score @s sack.buried_treasure_map matches 1.. run function sacks:ui/row {i:227}
execute if score @s sack.buried_trial_chambers_map matches 1.. run function sacks:ui/row {i:228}
execute if score @s sack.cartography_table matches 1.. run function sacks:ui/row {i:281}
execute if score @s sack.cauldron matches 1.. run function sacks:ui/row {i:283}
execute if score @s sack.chain_command_block matches 1.. run function sacks:ui/row {i:284}
execute if score @s sack.chainmail_boots matches 1.. run function sacks:ui/row {i:285}
execute if score @s sack.chainmail_chestplate matches 1.. run function sacks:ui/row {i:286}
execute if score @s sack.chainmail_helmet matches 1.. run function sacks:ui/row {i:287}
execute if score @s sack.chainmail_leggings matches 1.. run function sacks:ui/row {i:288}
execute if score @s sack.chest matches 1.. run function sacks:ui/row {i:289}
execute if score @s sack.chipped_anvil matches 1.. run function sacks:ui/row {i:302}
execute if score @s sack.composter matches 1.. run function sacks:ui/row {i:344}
execute if score @s sack.conduit matches 1.. run function sacks:ui/row {i:409}
execute if score @s sack.crafting_table matches 1.. run function sacks:ui/row {i:450}
execute if score @s sack.damaged_anvil matches 1.. run function sacks:ui/row {i:478}
execute if score @s sack.decorated_pot matches 1.. run function sacks:ui/row {i:501}
execute if score @s sack.desert_pyramid_map matches 1.. run function sacks:ui/row {i:518}
execute if score @s sack.desert_village_map matches 1.. run function sacks:ui/row {i:519}
execute if score @s sack.diamond_chestplate matches 1.. run function sacks:ui/row {i:524}
execute if score @s sack.enchanted_book matches 1.. run function sacks:ui/row {i:582}
execute if score @s sack.enchanting_table matches 1.. run function sacks:ui/row {i:584}
execute if score @s sack.ender_chest matches 1.. run function sacks:ui/row {i:591}
execute if score @s sack.filled_map matches 1.. run function sacks:ui/row {i:638}
execute if score @s sack.fletching_table matches 1.. run function sacks:ui/row {i:647}
execute if score @s sack.flower_pot matches 1.. run function sacks:ui/row {i:653}
execute if score @s sack.furnace matches 1.. run function sacks:ui/row {i:660}
execute if score @s sack.glow_item_frame matches 1.. run function sacks:ui/row {i:686}
execute if score @s sack.golden_chestplate matches 1.. run function sacks:ui/row {i:696}
execute if score @s sack.iron_bars matches 1.. run function sacks:ui/row {i:774}
execute if score @s sack.iron_chain matches 1.. run function sacks:ui/row {i:777}
execute if score @s sack.iron_chestplate matches 1.. run function sacks:ui/row {i:778}
execute if score @s sack.item_frame matches 1.. run function sacks:ui/row {i:791}
execute if score @s sack.jukebox matches 1.. run function sacks:ui/row {i:793}
execute if score @s sack.ladder matches 1.. run function sacks:ui/row {i:794}
execute if score @s sack.lead matches 1.. run function sacks:ui/row {i:801}
execute if score @s sack.leather_chestplate matches 1.. run function sacks:ui/row {i:804}
execute if score @s sack.lectern matches 1.. run function sacks:ui/row {i:817}
execute if score @s sack.loom matches 1.. run function sacks:ui/row {i:835}
execute if score @s sack.map matches 1.. run function sacks:ui/row {i:838}
execute if score @s sack.name_tag matches 1.. run function sacks:ui/row {i:894}
execute if score @s sack.netherite_chestplate matches 1.. run function sacks:ui/row {i:914}
execute if score @s sack.ocean_monument_map matches 1.. run function sacks:ui/row {i:931}
execute if score @s sack.painting matches 1.. run function sacks:ui/row {i:955}
execute if score @s sack.paper matches 1.. run function sacks:ui/row {i:959}
execute if score @s sack.plains_village_map matches 1.. run function sacks:ui/row {i:968}
execute if score @s sack.jungle_pyramid_map matches 1.. run function sacks:ui/row {i:1080}
execute if score @s sack.respawn_anchor matches 1.. run function sacks:ui/row {i:1109}
execute if score @s sack.savanna_village_map matches 1.. run function sacks:ui/row {i:1124}
execute if score @s sack.scaffolding matches 1.. run function sacks:ui/row {i:1125}
execute if score @s sack.smithing_table matches 1.. run function sacks:ui/row {i:1190}
execute if score @s sack.smoker matches 1.. run function sacks:ui/row {i:1191}
execute if score @s sack.snowy_village_map matches 1.. run function sacks:ui/row {i:1208}
execute if score @s sack.swamp_hut_map matches 1.. run function sacks:ui/row {i:1296}
execute if score @s sack.taiga_village_map matches 1.. run function sacks:ui/row {i:1298}
execute if score @s sack.warm_ocean_ruins_map matches 1.. run function sacks:ui/row {i:1367}
execute if score @s sack.woodland_mansion_map matches 1.. run function sacks:ui/row {i:1478}
execute if score @s sack.writable_book matches 1.. run function sacks:ui/row {i:1527}
execute if score @s sack.written_book matches 1.. run function sacks:ui/row {i:1528}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Vault","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 4"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
