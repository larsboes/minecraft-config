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
scoreboard players operation #pt sacks.calc += @s sack.chiseled_polished_blackstone
scoreboard players operation #pt sacks.calc += @s sack.chiseled_quartz_block
scoreboard players operation #pt sacks.calc += @s sack.chiseled_red_sandstone
scoreboard players operation #pt sacks.calc += @s sack.chiseled_resin_bricks
scoreboard players operation #pt sacks.calc += @s sack.chiseled_sandstone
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
scoreboard players operation #pt sacks.calc += @s sack.polished_blackstone_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.polished_blackstone_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.polished_blackstone_brick_wall
scoreboard players operation #pt sacks.calc += @s sack.polished_blackstone_bricks
scoreboard players operation #pt sacks.calc += @s sack.prismarine_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.prismarine_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.prismarine_bricks
scoreboard players operation #pt sacks.calc += @s sack.quartz_bricks
scoreboard players operation #pt sacks.calc += @s sack.resin_brick
scoreboard players operation #pt sacks.calc += @s sack.resin_brick_slab
scoreboard players operation #pt sacks.calc += @s sack.resin_brick_stairs
scoreboard players operation #pt sacks.calc += @s sack.resin_brick_wall
scoreboard players operation #pt sacks.calc += @s sack.resin_bricks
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
execute if score @s sack.chiseled_bookshelf matches 1.. run function sacks:ui/row {i:303}
execute if score @s sack.chiseled_cinnabar matches 1.. run function sacks:ui/row {i:304}
execute if score @s sack.chiseled_copper matches 1.. run function sacks:ui/row {i:305}
execute if score @s sack.chiseled_deepslate matches 1.. run function sacks:ui/row {i:306}
execute if score @s sack.chiseled_nether_bricks matches 1.. run function sacks:ui/row {i:307}
execute if score @s sack.chiseled_polished_blackstone matches 1.. run function sacks:ui/row {i:308}
execute if score @s sack.chiseled_quartz_block matches 1.. run function sacks:ui/row {i:309}
execute if score @s sack.chiseled_red_sandstone matches 1.. run function sacks:ui/row {i:310}
execute if score @s sack.chiseled_resin_bricks matches 1.. run function sacks:ui/row {i:311}
execute if score @s sack.chiseled_sandstone matches 1.. run function sacks:ui/row {i:312}
execute if score @s sack.chiseled_stone_bricks matches 1.. run function sacks:ui/row {i:313}
execute if score @s sack.chiseled_sulfur matches 1.. run function sacks:ui/row {i:314}
execute if score @s sack.chiseled_tuff matches 1.. run function sacks:ui/row {i:315}
execute if score @s sack.chiseled_tuff_bricks matches 1.. run function sacks:ui/row {i:316}
execute if score @s sack.cinnabar_brick_slab matches 1.. run function sacks:ui/row {i:320}
execute if score @s sack.cinnabar_brick_stairs matches 1.. run function sacks:ui/row {i:321}
execute if score @s sack.cinnabar_brick_wall matches 1.. run function sacks:ui/row {i:322}
execute if score @s sack.cinnabar_bricks matches 1.. run function sacks:ui/row {i:323}
execute if score @s sack.cracked_deepslate_bricks matches 1.. run function sacks:ui/row {i:444}
execute if score @s sack.cracked_deepslate_tiles matches 1.. run function sacks:ui/row {i:445}
execute if score @s sack.cracked_nether_bricks matches 1.. run function sacks:ui/row {i:446}
execute if score @s sack.cracked_polished_blackstone_bricks matches 1.. run function sacks:ui/row {i:447}
execute if score @s sack.cracked_stone_bricks matches 1.. run function sacks:ui/row {i:448}
execute if score @s sack.deepslate_brick_slab matches 1.. run function sacks:ui/row {i:502}
execute if score @s sack.deepslate_brick_stairs matches 1.. run function sacks:ui/row {i:503}
execute if score @s sack.deepslate_brick_wall matches 1.. run function sacks:ui/row {i:504}
execute if score @s sack.deepslate_bricks matches 1.. run function sacks:ui/row {i:505}
execute if score @s sack.deepslate_tile_slab matches 1.. run function sacks:ui/row {i:514}
execute if score @s sack.deepslate_tile_stairs matches 1.. run function sacks:ui/row {i:515}
execute if score @s sack.deepslate_tile_wall matches 1.. run function sacks:ui/row {i:516}
execute if score @s sack.deepslate_tiles matches 1.. run function sacks:ui/row {i:517}
execute if score @s sack.end_stone_brick_slab matches 1.. run function sacks:ui/row {i:587}
execute if score @s sack.end_stone_brick_stairs matches 1.. run function sacks:ui/row {i:588}
execute if score @s sack.end_stone_brick_wall matches 1.. run function sacks:ui/row {i:589}
execute if score @s sack.end_stone_bricks matches 1.. run function sacks:ui/row {i:590}
execute if score @s sack.infested_chiseled_stone_bricks matches 1.. run function sacks:ui/row {i:766}
execute if score @s sack.infested_cracked_stone_bricks matches 1.. run function sacks:ui/row {i:768}
execute if score @s sack.infested_mossy_stone_bricks matches 1.. run function sacks:ui/row {i:770}
execute if score @s sack.infested_stone_bricks matches 1.. run function sacks:ui/row {i:772}
execute if score @s sack.mossy_stone_brick_slab matches 1.. run function sacks:ui/row {i:854}
execute if score @s sack.mossy_stone_brick_stairs matches 1.. run function sacks:ui/row {i:855}
execute if score @s sack.mossy_stone_brick_wall matches 1.. run function sacks:ui/row {i:856}
execute if score @s sack.mossy_stone_bricks matches 1.. run function sacks:ui/row {i:857}
execute if score @s sack.mud_brick_slab matches 1.. run function sacks:ui/row {i:859}
execute if score @s sack.mud_brick_stairs matches 1.. run function sacks:ui/row {i:860}
execute if score @s sack.mud_brick_wall matches 1.. run function sacks:ui/row {i:861}
execute if score @s sack.mud_bricks matches 1.. run function sacks:ui/row {i:862}
execute if score @s sack.nether_brick matches 1.. run function sacks:ui/row {i:896}
execute if score @s sack.nether_brick_fence matches 1.. run function sacks:ui/row {i:897}
execute if score @s sack.nether_brick_slab matches 1.. run function sacks:ui/row {i:898}
execute if score @s sack.red_nether_brick_slab matches 1.. run function sacks:ui/row {i:899}
execute if score @s sack.nether_brick_stairs matches 1.. run function sacks:ui/row {i:900}
execute if score @s sack.red_nether_brick_stairs matches 1.. run function sacks:ui/row {i:901}
execute if score @s sack.nether_brick_wall matches 1.. run function sacks:ui/row {i:902}
execute if score @s sack.red_nether_brick_wall matches 1.. run function sacks:ui/row {i:903}
execute if score @s sack.nether_bricks matches 1.. run function sacks:ui/row {i:904}
execute if score @s sack.red_nether_bricks matches 1.. run function sacks:ui/row {i:905}
execute if score @s sack.polished_blackstone_brick_slab matches 1.. run function sacks:ui/row {i:990}
execute if score @s sack.polished_blackstone_brick_stairs matches 1.. run function sacks:ui/row {i:991}
execute if score @s sack.polished_blackstone_brick_wall matches 1.. run function sacks:ui/row {i:992}
execute if score @s sack.polished_blackstone_bricks matches 1.. run function sacks:ui/row {i:993}
execute if score @s sack.prismarine_brick_slab matches 1.. run function sacks:ui/row {i:1063}
execute if score @s sack.prismarine_brick_stairs matches 1.. run function sacks:ui/row {i:1064}
execute if score @s sack.prismarine_bricks matches 1.. run function sacks:ui/row {i:1065}
execute if score @s sack.quartz_bricks matches 1.. run function sacks:ui/row {i:1082}
execute if score @s sack.resin_brick matches 1.. run function sacks:ui/row {i:1103}
execute if score @s sack.resin_brick_slab matches 1.. run function sacks:ui/row {i:1104}
execute if score @s sack.resin_brick_stairs matches 1.. run function sacks:ui/row {i:1105}
execute if score @s sack.resin_brick_wall matches 1.. run function sacks:ui/row {i:1106}
execute if score @s sack.resin_bricks matches 1.. run function sacks:ui/row {i:1107}
execute if score @s sack.stone_brick_slab matches 1.. run function sacks:ui/row {i:1266}
execute if score @s sack.stone_brick_stairs matches 1.. run function sacks:ui/row {i:1267}
execute if score @s sack.stone_brick_wall matches 1.. run function sacks:ui/row {i:1268}
execute if score @s sack.stone_bricks matches 1.. run function sacks:ui/row {i:1269}
execute if score @s sack.sulfur_brick_slab matches 1.. run function sacks:ui/row {i:1283}
execute if score @s sack.sulfur_brick_stairs matches 1.. run function sacks:ui/row {i:1284}
execute if score @s sack.sulfur_brick_wall matches 1.. run function sacks:ui/row {i:1285}
execute if score @s sack.sulfur_bricks matches 1.. run function sacks:ui/row {i:1286}
execute if score @s sack.tuff_brick_slab matches 1.. run function sacks:ui/row {i:1348}
execute if score @s sack.tuff_brick_stairs matches 1.. run function sacks:ui/row {i:1349}
execute if score @s sack.tuff_brick_wall matches 1.. run function sacks:ui/row {i:1350}
execute if score @s sack.tuff_bricks matches 1.. run function sacks:ui/row {i:1351}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Vault","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 4"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
