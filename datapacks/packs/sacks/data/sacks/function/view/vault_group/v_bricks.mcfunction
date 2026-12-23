# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 62
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"block/stone_bricks"},{"text":" Bricks & Tiles","color":"red"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players set #pt sacks.calc 0
scoreboard players operation #pt sacks.calc += @s sack.brick_slab
scoreboard players operation #pt sacks.calc += @s sack.brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.brick_wall
scoreboard players operation #pt sacks.calc += @s sack.bricks
scoreboard players operation #pt sacks.calc += @s sack.chiseled_bookshelf
scoreboard players operation #pt sacks.calc += @s sack.chiseled_cinnabar
scoreboard players operation #pt sacks.calc += @s sack.chiseled_copper
scoreboard players operation #pt sacks.calc += @s sack.chiseled_deepslate
scoreboard players operation #pt sacks.calc += @s sack.chiseled_nether_bricks
scoreboard players operation #pt sacks.calc += @s sack.chiseled_packed_ice
scoreboard players operation #pt sacks.calc += @s sack.chiseled_polished_blackstone
scoreboard players operation #pt sacks.calc += @s sack.chiseled_quartz_block
scoreboard players operation #pt sacks.calc += @s sack.chiseled_red_sandstone
scoreboard players operation #pt sacks.calc += @s sack.chiseled_resin_bricks
scoreboard players operation #pt sacks.calc += @s sack.chiseled_sandstone
scoreboard players operation #pt sacks.calc += @s sack.chiseled_soulshale
scoreboard players operation #pt sacks.calc += @s sack.chiseled_stone_bricks
scoreboard players operation #pt sacks.calc += @s sack.chiseled_sulfur
scoreboard players operation #pt sacks.calc += @s sack.chiseled_tuff
scoreboard players operation #pt sacks.calc += @s sack.chiseled_tuff_bricks
scoreboard players operation #pt sacks.calc += @s sack.cinnabar_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.cinnabar_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.cinnabar_brick_wall
scoreboard players operation #pt sacks.calc += @s sack.cinnabar_bricks
scoreboard players operation #pt sacks.calc += @s sack.cracked_deepslate_bricks
scoreboard players operation #pt sacks.calc += @s sack.cracked_deepslate_tiles
scoreboard players operation #pt sacks.calc += @s sack.cracked_nether_bricks
scoreboard players operation #pt sacks.calc += @s sack.cracked_polished_blackstone_bricks
scoreboard players operation #pt sacks.calc += @s sack.cracked_stone_bricks
scoreboard players operation #pt sacks.calc += @s sack.deepslate_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.deepslate_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.deepslate_brick_wall
scoreboard players operation #pt sacks.calc += @s sack.deepslate_bricks
scoreboard players operation #pt sacks.calc += @s sack.deepslate_tile_slab
scoreboard players operation #pt sacks.calc += @s sack.deepslate_tile_stairs
scoreboard players operation #pt sacks.calc += @s sack.deepslate_tile_wall
scoreboard players operation #pt sacks.calc += @s sack.deepslate_tiles
scoreboard players operation #pt sacks.calc += @s sack.end_stone_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.end_stone_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.end_stone_brick_wall
scoreboard players operation #pt sacks.calc += @s sack.end_stone_bricks
scoreboard players operation #pt sacks.calc += @s sack.infested_chiseled_stone_bricks
scoreboard players operation #pt sacks.calc += @s sack.infested_cracked_stone_bricks
scoreboard players operation #pt sacks.calc += @s sack.infested_mossy_stone_bricks
scoreboard players operation #pt sacks.calc += @s sack.infested_stone_bricks
scoreboard players operation #pt sacks.calc += @s sack.mossy_stone_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.mossy_stone_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.mossy_stone_brick_wall
scoreboard players operation #pt sacks.calc += @s sack.mossy_stone_bricks
scoreboard players operation #pt sacks.calc += @s sack.mud_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.mud_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.mud_brick_wall
scoreboard players operation #pt sacks.calc += @s sack.mud_bricks
scoreboard players operation #pt sacks.calc += @s sack.nether_brick
scoreboard players operation #pt sacks.calc += @s sack.nether_brick_fence
scoreboard players operation #pt sacks.calc += @s sack.nether_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.red_nether_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.nether_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.red_nether_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.nether_brick_wall
scoreboard players operation #pt sacks.calc += @s sack.red_nether_brick_wall
scoreboard players operation #pt sacks.calc += @s sack.nether_bricks
scoreboard players operation #pt sacks.calc += @s sack.red_nether_bricks
scoreboard players operation #pt sacks.calc += @s sack.packed_ice_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.packed_ice_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.packed_ice_brick_wall
scoreboard players operation #pt sacks.calc += @s sack.packed_ice_bricks
scoreboard players operation #pt sacks.calc += @s sack.polished_blackstone_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.polished_blackstone_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.polished_blackstone_brick_wall
scoreboard players operation #pt sacks.calc += @s sack.polished_blackstone_bricks
scoreboard players operation #pt sacks.calc += @s sack.polished_calcite_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.polished_calcite_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.polished_calcite_brick_wall
scoreboard players operation #pt sacks.calc += @s sack.polished_calcite_bricks
scoreboard players operation #pt sacks.calc += @s sack.prismarine_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.prismarine_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.prismarine_bricks
scoreboard players operation #pt sacks.calc += @s sack.quartz_bricks
scoreboard players operation #pt sacks.calc += @s sack.resin_brick
scoreboard players operation #pt sacks.calc += @s sack.resin_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.resin_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.resin_brick_wall
scoreboard players operation #pt sacks.calc += @s sack.resin_bricks
scoreboard players operation #pt sacks.calc += @s sack.snow_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.snow_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.snow_brick_wall
scoreboard players operation #pt sacks.calc += @s sack.snow_bricks
scoreboard players operation #pt sacks.calc += @s sack.stone_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.stone_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.stone_brick_wall
scoreboard players operation #pt sacks.calc += @s sack.stone_bricks
scoreboard players operation #pt sacks.calc += @s sack.sulfur_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.sulfur_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.sulfur_brick_wall
scoreboard players operation #pt sacks.calc += @s sack.sulfur_bricks
scoreboard players operation #pt sacks.calc += @s sack.tuff_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.tuff_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.tuff_brick_wall
scoreboard players operation #pt sacks.calc += @s sack.tuff_bricks
scoreboard players operation #v sacks.calc = #pt sacks.calc
function sacks:fmt
data modify storage sacks:arg total set from storage sacks:fmt out
execute if score #pt sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored here yet. Store everything or Import fills it.","color":"gray"},"width":300}
execute if score #pt sacks.calc matches 1.. run function sacks:ui/part/vault_group_status/v_bricks with storage sacks:arg
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
execute if score @s sack.brick_slab matches 1.. run function sacks:ui/row {i:199}
execute if score @s sack.brick_stairs matches 1.. run function sacks:ui/row {i:200}
execute if score @s sack.brick_wall matches 1.. run function sacks:ui/row {i:201}
execute if score @s sack.bricks matches 1.. run function sacks:ui/row {i:202}
execute if score @s sack.chiseled_bookshelf matches 1.. run function sacks:ui/row {i:308}
execute if score @s sack.chiseled_cinnabar matches 1.. run function sacks:ui/row {i:309}
execute if score @s sack.chiseled_copper matches 1.. run function sacks:ui/row {i:310}
execute if score @s sack.chiseled_deepslate matches 1.. run function sacks:ui/row {i:311}
execute if score @s sack.chiseled_nether_bricks matches 1.. run function sacks:ui/row {i:312}
execute if score @s sack.chiseled_packed_ice matches 1.. run function sacks:ui/row {i:313}
execute if score @s sack.chiseled_polished_blackstone matches 1.. run function sacks:ui/row {i:314}
execute if score @s sack.chiseled_quartz_block matches 1.. run function sacks:ui/row {i:315}
execute if score @s sack.chiseled_red_sandstone matches 1.. run function sacks:ui/row {i:316}
execute if score @s sack.chiseled_resin_bricks matches 1.. run function sacks:ui/row {i:317}
execute if score @s sack.chiseled_sandstone matches 1.. run function sacks:ui/row {i:318}
execute if score @s sack.chiseled_soulshale matches 1.. run function sacks:ui/row {i:319}
execute if score @s sack.chiseled_stone_bricks matches 1.. run function sacks:ui/row {i:320}
execute if score @s sack.chiseled_sulfur matches 1.. run function sacks:ui/row {i:321}
execute if score @s sack.chiseled_tuff matches 1.. run function sacks:ui/row {i:322}
execute if score @s sack.chiseled_tuff_bricks matches 1.. run function sacks:ui/row {i:323}
execute if score @s sack.cinnabar_brick_slab matches 1.. run function sacks:ui/row {i:327}
execute if score @s sack.cinnabar_brick_stairs matches 1.. run function sacks:ui/row {i:328}
execute if score @s sack.cinnabar_brick_wall matches 1.. run function sacks:ui/row {i:329}
execute if score @s sack.cinnabar_bricks matches 1.. run function sacks:ui/row {i:330}
execute if score @s sack.cracked_deepslate_bricks matches 1.. run function sacks:ui/row {i:451}
execute if score @s sack.cracked_deepslate_tiles matches 1.. run function sacks:ui/row {i:452}
execute if score @s sack.cracked_nether_bricks matches 1.. run function sacks:ui/row {i:453}
execute if score @s sack.cracked_polished_blackstone_bricks matches 1.. run function sacks:ui/row {i:454}
execute if score @s sack.cracked_stone_bricks matches 1.. run function sacks:ui/row {i:455}
execute if score @s sack.deepslate_brick_slab matches 1.. run function sacks:ui/row {i:509}
execute if score @s sack.deepslate_brick_stairs matches 1.. run function sacks:ui/row {i:510}
execute if score @s sack.deepslate_brick_wall matches 1.. run function sacks:ui/row {i:511}
execute if score @s sack.deepslate_bricks matches 1.. run function sacks:ui/row {i:512}
execute if score @s sack.deepslate_tile_slab matches 1.. run function sacks:ui/row {i:521}
execute if score @s sack.deepslate_tile_stairs matches 1.. run function sacks:ui/row {i:522}
execute if score @s sack.deepslate_tile_wall matches 1.. run function sacks:ui/row {i:523}
execute if score @s sack.deepslate_tiles matches 1.. run function sacks:ui/row {i:524}
execute if score @s sack.end_stone_brick_slab matches 1.. run function sacks:ui/row {i:594}
execute if score @s sack.end_stone_brick_stairs matches 1.. run function sacks:ui/row {i:595}
execute if score @s sack.end_stone_brick_wall matches 1.. run function sacks:ui/row {i:596}
execute if score @s sack.end_stone_bricks matches 1.. run function sacks:ui/row {i:597}
execute if score @s sack.infested_chiseled_stone_bricks matches 1.. run function sacks:ui/row {i:776}
execute if score @s sack.infested_cracked_stone_bricks matches 1.. run function sacks:ui/row {i:778}
execute if score @s sack.infested_mossy_stone_bricks matches 1.. run function sacks:ui/row {i:780}
execute if score @s sack.infested_stone_bricks matches 1.. run function sacks:ui/row {i:782}
execute if score @s sack.mossy_stone_brick_slab matches 1.. run function sacks:ui/row {i:864}
execute if score @s sack.mossy_stone_brick_stairs matches 1.. run function sacks:ui/row {i:865}
execute if score @s sack.mossy_stone_brick_wall matches 1.. run function sacks:ui/row {i:866}
execute if score @s sack.mossy_stone_bricks matches 1.. run function sacks:ui/row {i:867}
execute if score @s sack.mud_brick_slab matches 1.. run function sacks:ui/row {i:869}
execute if score @s sack.mud_brick_stairs matches 1.. run function sacks:ui/row {i:870}
execute if score @s sack.mud_brick_wall matches 1.. run function sacks:ui/row {i:871}
execute if score @s sack.mud_bricks matches 1.. run function sacks:ui/row {i:872}
execute if score @s sack.nether_brick matches 1.. run function sacks:ui/row {i:907}
execute if score @s sack.nether_brick_fence matches 1.. run function sacks:ui/row {i:908}
execute if score @s sack.nether_brick_slab matches 1.. run function sacks:ui/row {i:909}
execute if score @s sack.red_nether_brick_slab matches 1.. run function sacks:ui/row {i:910}
execute if score @s sack.nether_brick_stairs matches 1.. run function sacks:ui/row {i:911}
execute if score @s sack.red_nether_brick_stairs matches 1.. run function sacks:ui/row {i:912}
execute if score @s sack.nether_brick_wall matches 1.. run function sacks:ui/row {i:913}
execute if score @s sack.red_nether_brick_wall matches 1.. run function sacks:ui/row {i:914}
execute if score @s sack.nether_bricks matches 1.. run function sacks:ui/row {i:915}
execute if score @s sack.red_nether_bricks matches 1.. run function sacks:ui/row {i:916}
execute if score @s sack.packed_ice_brick_slab matches 1.. run function sacks:ui/row {i:965}
execute if score @s sack.packed_ice_brick_stairs matches 1.. run function sacks:ui/row {i:966}
execute if score @s sack.packed_ice_brick_wall matches 1.. run function sacks:ui/row {i:967}
execute if score @s sack.packed_ice_bricks matches 1.. run function sacks:ui/row {i:968}
execute if score @s sack.polished_blackstone_brick_slab matches 1.. run function sacks:ui/row {i:1005}
execute if score @s sack.polished_blackstone_brick_stairs matches 1.. run function sacks:ui/row {i:1006}
execute if score @s sack.polished_blackstone_brick_wall matches 1.. run function sacks:ui/row {i:1007}
execute if score @s sack.polished_blackstone_bricks matches 1.. run function sacks:ui/row {i:1008}
execute if score @s sack.polished_calcite_brick_slab matches 1.. run function sacks:ui/row {i:1015}
execute if score @s sack.polished_calcite_brick_stairs matches 1.. run function sacks:ui/row {i:1016}
execute if score @s sack.polished_calcite_brick_wall matches 1.. run function sacks:ui/row {i:1017}
execute if score @s sack.polished_calcite_bricks matches 1.. run function sacks:ui/row {i:1018}
execute if score @s sack.prismarine_brick_slab matches 1.. run function sacks:ui/row {i:1086}
execute if score @s sack.prismarine_brick_stairs matches 1.. run function sacks:ui/row {i:1087}
execute if score @s sack.prismarine_bricks matches 1.. run function sacks:ui/row {i:1088}
execute if score @s sack.quartz_bricks matches 1.. run function sacks:ui/row {i:1105}
execute if score @s sack.resin_brick matches 1.. run function sacks:ui/row {i:1126}
execute if score @s sack.resin_brick_slab matches 1.. run function sacks:ui/row {i:1127}
execute if score @s sack.resin_brick_stairs matches 1.. run function sacks:ui/row {i:1128}
execute if score @s sack.resin_brick_wall matches 1.. run function sacks:ui/row {i:1129}
execute if score @s sack.resin_bricks matches 1.. run function sacks:ui/row {i:1130}
execute if score @s sack.snow_brick_slab matches 1.. run function sacks:ui/row {i:1231}
execute if score @s sack.snow_brick_stairs matches 1.. run function sacks:ui/row {i:1232}
execute if score @s sack.snow_brick_wall matches 1.. run function sacks:ui/row {i:1233}
execute if score @s sack.snow_bricks matches 1.. run function sacks:ui/row {i:1234}
execute if score @s sack.stone_brick_slab matches 1.. run function sacks:ui/row {i:1293}
execute if score @s sack.stone_brick_stairs matches 1.. run function sacks:ui/row {i:1294}
execute if score @s sack.stone_brick_wall matches 1.. run function sacks:ui/row {i:1295}
execute if score @s sack.stone_bricks matches 1.. run function sacks:ui/row {i:1296}
execute if score @s sack.sulfur_brick_slab matches 1.. run function sacks:ui/row {i:1310}
execute if score @s sack.sulfur_brick_stairs matches 1.. run function sacks:ui/row {i:1311}
execute if score @s sack.sulfur_brick_wall matches 1.. run function sacks:ui/row {i:1312}
execute if score @s sack.sulfur_bricks matches 1.. run function sacks:ui/row {i:1313}
execute if score @s sack.tuff_brick_slab matches 1.. run function sacks:ui/row {i:1375}
execute if score @s sack.tuff_brick_stairs matches 1.. run function sacks:ui/row {i:1376}
execute if score @s sack.tuff_brick_wall matches 1.. run function sacks:ui/row {i:1377}
execute if score @s sack.tuff_bricks matches 1.. run function sacks:ui/row {i:1378}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Vault","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 4"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
