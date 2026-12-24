# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 65
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"block/fern"},{"text":" Nature","color":"green"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players set #pt sacks.calc 0
scoreboard players operation #pt sacks.calc += @s sack.allium
scoreboard players operation #pt sacks.calc += @s sack.azalea
scoreboard players operation #pt sacks.calc += @s sack.azalea_leaves
scoreboard players operation #pt sacks.calc += @s sack.azure_bluet
scoreboard players operation #pt sacks.calc += @s sack.big_dripleaf
scoreboard players operation #pt sacks.calc += @s sack.brain_coral
scoreboard players operation #pt sacks.calc += @s sack.brain_coral_block
scoreboard players operation #pt sacks.calc += @s sack.brain_coral_fan
scoreboard players operation #pt sacks.calc += @s sack.bubble_coral
scoreboard players operation #pt sacks.calc += @s sack.bubble_coral_block
scoreboard players operation #pt sacks.calc += @s sack.bubble_coral_fan
scoreboard players operation #pt sacks.calc += @s sack.bush
scoreboard players operation #pt sacks.calc += @s sack.cactus_flower
scoreboard players operation #pt sacks.calc += @s sack.calibrated_sculk_sensor
scoreboard players operation #pt sacks.calc += @s sack.carved_pumpkin
scoreboard players operation #pt sacks.calc += @s sack.chorus_flower
scoreboard players operation #pt sacks.calc += @s sack.closed_eyeblossom
scoreboard players operation #pt sacks.calc += @s sack.cornflower
scoreboard players operation #pt sacks.calc += @s sack.dandelion
scoreboard players operation #pt sacks.calc += @s sack.dead_brain_coral
scoreboard players operation #pt sacks.calc += @s sack.dead_brain_coral_block
scoreboard players operation #pt sacks.calc += @s sack.dead_brain_coral_fan
scoreboard players operation #pt sacks.calc += @s sack.dead_bubble_coral
scoreboard players operation #pt sacks.calc += @s sack.dead_bubble_coral_block
scoreboard players operation #pt sacks.calc += @s sack.dead_bubble_coral_fan
scoreboard players operation #pt sacks.calc += @s sack.dead_bush
scoreboard players operation #pt sacks.calc += @s sack.dead_fire_coral
scoreboard players operation #pt sacks.calc += @s sack.dead_fire_coral_block
scoreboard players operation #pt sacks.calc += @s sack.dead_fire_coral_fan
scoreboard players operation #pt sacks.calc += @s sack.dead_horn_coral
scoreboard players operation #pt sacks.calc += @s sack.dead_horn_coral_block
scoreboard players operation #pt sacks.calc += @s sack.dead_horn_coral_fan
scoreboard players operation #pt sacks.calc += @s sack.dead_tube_coral
scoreboard players operation #pt sacks.calc += @s sack.dead_tube_coral_block
scoreboard players operation #pt sacks.calc += @s sack.dead_tube_coral_fan
scoreboard players operation #pt sacks.calc += @s sack.dragon_egg
scoreboard players operation #pt sacks.calc += @s sack.dried_kelp
scoreboard players operation #pt sacks.calc += @s sack.dried_kelp_block
scoreboard players operation #pt sacks.calc += @s sack.blue_egg
scoreboard players operation #pt sacks.calc += @s sack.brown_egg
scoreboard players operation #pt sacks.calc += @s sack.fern
scoreboard players operation #pt sacks.calc += @s sack.fire_coral
scoreboard players operation #pt sacks.calc += @s sack.fire_coral_block
scoreboard players operation #pt sacks.calc += @s sack.fire_coral_fan
scoreboard players operation #pt sacks.calc += @s sack.firefly_bush
scoreboard players operation #pt sacks.calc += @s sack.flowering_azalea
scoreboard players operation #pt sacks.calc += @s sack.flowering_azalea_leaves
scoreboard players operation #pt sacks.calc += @s sack.glistering_melon_slice
scoreboard players operation #pt sacks.calc += @s sack.golden_dandelion
scoreboard players operation #pt sacks.calc += @s sack.grass_block
scoreboard players operation #pt sacks.calc += @s sack.hanging_roots
scoreboard players operation #pt sacks.calc += @s sack.hay_block
scoreboard players operation #pt sacks.calc += @s sack.honeycomb
scoreboard players operation #pt sacks.calc += @s sack.honeycomb_block
scoreboard players operation #pt sacks.calc += @s sack.horn_coral
scoreboard players operation #pt sacks.calc += @s sack.horn_coral_block
scoreboard players operation #pt sacks.calc += @s sack.horn_coral_fan
scoreboard players operation #pt sacks.calc += @s sack.large_fern
scoreboard players operation #pt sacks.calc += @s sack.leaf_litter
scoreboard players operation #pt sacks.calc += @s sack.acacia_leaves
scoreboard players operation #pt sacks.calc += @s sack.birch_leaves
scoreboard players operation #pt sacks.calc += @s sack.cherry_leaves
scoreboard players operation #pt sacks.calc += @s sack.dark_oak_leaves
scoreboard players operation #pt sacks.calc += @s sack.jungle_leaves
scoreboard players operation #pt sacks.calc += @s sack.mangrove_leaves
scoreboard players operation #pt sacks.calc += @s sack.oak_leaves
scoreboard players operation #pt sacks.calc += @s sack.pale_oak_leaves
scoreboard players operation #pt sacks.calc += @s sack.spruce_leaves
scoreboard players operation #pt sacks.calc += @s sack.lilac
scoreboard players operation #pt sacks.calc += @s sack.lily_of_the_valley
scoreboard players operation #pt sacks.calc += @s sack.lily_pad
scoreboard players operation #pt sacks.calc += @s sack.melon
scoreboard players operation #pt sacks.calc += @s sack.melon_seeds
scoreboard players operation #pt sacks.calc += @s sack.moss_carpet
scoreboard players operation #pt sacks.calc += @s sack.brown_mushroom
scoreboard players operation #pt sacks.calc += @s sack.red_mushroom
scoreboard players operation #pt sacks.calc += @s sack.brown_mushroom_block
scoreboard players operation #pt sacks.calc += @s sack.red_mushroom_block
scoreboard players operation #pt sacks.calc += @s sack.mushroom_stew
scoreboard players operation #pt sacks.calc += @s sack.mycelium
scoreboard players operation #pt sacks.calc += @s sack.nether_wart_block
scoreboard players operation #pt sacks.calc += @s sack.crimson_nylium
scoreboard players operation #pt sacks.calc += @s sack.warped_nylium
scoreboard players operation #pt sacks.calc += @s sack.open_eyeblossom
scoreboard players operation #pt sacks.calc += @s sack.blue_orchid
scoreboard players operation #pt sacks.calc += @s sack.oxeye_daisy
scoreboard players operation #pt sacks.calc += @s sack.pale_hanging_moss
scoreboard players operation #pt sacks.calc += @s sack.pale_moss_block
scoreboard players operation #pt sacks.calc += @s sack.pale_moss_carpet
scoreboard players operation #pt sacks.calc += @s sack.peony
scoreboard players operation #pt sacks.calc += @s sack.pink_petals
scoreboard players operation #pt sacks.calc += @s sack.pitcher_plant
scoreboard players operation #pt sacks.calc += @s sack.podzol
scoreboard players operation #pt sacks.calc += @s sack.orange_poplar_leaves
scoreboard players operation #pt sacks.calc += @s sack.red_poplar_leaves
scoreboard players operation #pt sacks.calc += @s sack.yellow_poplar_leaves
scoreboard players operation #pt sacks.calc += @s sack.poplar_sapling
scoreboard players operation #pt sacks.calc += @s sack.poppy
scoreboard players operation #pt sacks.calc += @s sack.pumpkin_pie
scoreboard players operation #pt sacks.calc += @s sack.pumpkin_seeds
scoreboard players operation #pt sacks.calc += @s sack.crimson_roots
scoreboard players operation #pt sacks.calc += @s sack.mangrove_roots
scoreboard players operation #pt sacks.calc += @s sack.warped_roots
scoreboard players operation #pt sacks.calc += @s sack.rose_bush
scoreboard players operation #pt sacks.calc += @s sack.sculk
scoreboard players operation #pt sacks.calc += @s sack.sculk_catalyst
scoreboard players operation #pt sacks.calc += @s sack.sculk_sensor
scoreboard players operation #pt sacks.calc += @s sack.sculk_shrieker
scoreboard players operation #pt sacks.calc += @s sack.sculk_vein
scoreboard players operation #pt sacks.calc += @s sack.seagrass
scoreboard players operation #pt sacks.calc += @s sack.shelf_mushroom
scoreboard players operation #pt sacks.calc += @s sack.short_dry_grass
scoreboard players operation #pt sacks.calc += @s sack.short_grass
scoreboard players operation #pt sacks.calc += @s sack.small_dripleaf
scoreboard players operation #pt sacks.calc += @s sack.sniffer_egg
scoreboard players operation #pt sacks.calc += @s sack.sponge
scoreboard players operation #pt sacks.calc += @s sack.spore_blossom
scoreboard players operation #pt sacks.calc += @s sack.sunflower
scoreboard players operation #pt sacks.calc += @s sack.suspicious_gravel
scoreboard players operation #pt sacks.calc += @s sack.suspicious_sand
scoreboard players operation #pt sacks.calc += @s sack.tall_dry_grass
scoreboard players operation #pt sacks.calc += @s sack.tall_grass
scoreboard players operation #pt sacks.calc += @s sack.tube_coral
scoreboard players operation #pt sacks.calc += @s sack.tube_coral_block
scoreboard players operation #pt sacks.calc += @s sack.tube_coral_fan
scoreboard players operation #pt sacks.calc += @s sack.orange_tulip
scoreboard players operation #pt sacks.calc += @s sack.pink_tulip
scoreboard players operation #pt sacks.calc += @s sack.red_tulip
scoreboard players operation #pt sacks.calc += @s sack.white_tulip
scoreboard players operation #pt sacks.calc += @s sack.turtle_egg
scoreboard players operation #pt sacks.calc += @s sack.twisting_vines
scoreboard players operation #pt sacks.calc += @s sack.vine
scoreboard players operation #pt sacks.calc += @s sack.warped_wart_block
scoreboard players operation #pt sacks.calc += @s sack.weeping_vines
scoreboard players operation #pt sacks.calc += @s sack.wet_sponge
scoreboard players operation #pt sacks.calc += @s sack.wildflowers
scoreboard players operation #pt sacks.calc += @s sack.wither_rose
scoreboard players operation #v sacks.calc = #pt sacks.calc
function sacks:fmt
data modify storage sacks:arg total set from storage sacks:fmt out
execute if score #pt sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored here yet. Store everything or Import fills it.","color":"gray"},"width":300}
execute if score #pt sacks.calc matches 1.. run function sacks:ui/part/vault_group_status/v_nature with storage sacks:arg
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
execute if score @s sack.allium matches 1.. run function sacks:ui/row {i:111}
execute if score @s sack.azalea matches 1.. run function sacks:ui/row {i:125}
execute if score @s sack.azalea_leaves matches 1.. run function sacks:ui/row {i:126}
execute if score @s sack.azure_bluet matches 1.. run function sacks:ui/row {i:127}
execute if score @s sack.big_dripleaf matches 1.. run function sacks:ui/row {i:168}
execute if score @s sack.brain_coral matches 1.. run function sacks:ui/row {i:192}
execute if score @s sack.brain_coral_block matches 1.. run function sacks:ui/row {i:193}
execute if score @s sack.brain_coral_fan matches 1.. run function sacks:ui/row {i:194}
execute if score @s sack.bubble_coral matches 1.. run function sacks:ui/row {i:205}
execute if score @s sack.bubble_coral_block matches 1.. run function sacks:ui/row {i:206}
execute if score @s sack.bubble_coral_fan matches 1.. run function sacks:ui/row {i:207}
execute if score @s sack.bush matches 1.. run function sacks:ui/row {i:231}
execute if score @s sack.cactus_flower matches 1.. run function sacks:ui/row {i:244}
execute if score @s sack.calibrated_sculk_sensor matches 1.. run function sacks:ui/row {i:250}
execute if score @s sack.carved_pumpkin matches 1.. run function sacks:ui/row {i:287}
execute if score @s sack.chorus_flower matches 1.. run function sacks:ui/row {i:324}
execute if score @s sack.closed_eyeblossom matches 1.. run function sacks:ui/row {i:336}
execute if score @s sack.cornflower matches 1.. run function sacks:ui/row {i:450}
execute if score @s sack.dandelion matches 1.. run function sacks:ui/row {i:486}
execute if score @s sack.dead_brain_coral matches 1.. run function sacks:ui/row {i:492}
execute if score @s sack.dead_brain_coral_block matches 1.. run function sacks:ui/row {i:493}
execute if score @s sack.dead_brain_coral_fan matches 1.. run function sacks:ui/row {i:494}
execute if score @s sack.dead_bubble_coral matches 1.. run function sacks:ui/row {i:495}
execute if score @s sack.dead_bubble_coral_block matches 1.. run function sacks:ui/row {i:496}
execute if score @s sack.dead_bubble_coral_fan matches 1.. run function sacks:ui/row {i:497}
execute if score @s sack.dead_bush matches 1.. run function sacks:ui/row {i:498}
execute if score @s sack.dead_fire_coral matches 1.. run function sacks:ui/row {i:499}
execute if score @s sack.dead_fire_coral_block matches 1.. run function sacks:ui/row {i:500}
execute if score @s sack.dead_fire_coral_fan matches 1.. run function sacks:ui/row {i:501}
execute if score @s sack.dead_horn_coral matches 1.. run function sacks:ui/row {i:502}
execute if score @s sack.dead_horn_coral_block matches 1.. run function sacks:ui/row {i:503}
execute if score @s sack.dead_horn_coral_fan matches 1.. run function sacks:ui/row {i:504}
execute if score @s sack.dead_tube_coral matches 1.. run function sacks:ui/row {i:505}
execute if score @s sack.dead_tube_coral_block matches 1.. run function sacks:ui/row {i:506}
execute if score @s sack.dead_tube_coral_fan matches 1.. run function sacks:ui/row {i:507}
execute if score @s sack.dragon_egg matches 1.. run function sacks:ui/row {i:560}
execute if score @s sack.dried_kelp matches 1.. run function sacks:ui/row {i:563}
execute if score @s sack.dried_kelp_block matches 1.. run function sacks:ui/row {i:564}
execute if score @s sack.blue_egg matches 1.. run function sacks:ui/row {i:584}
execute if score @s sack.brown_egg matches 1.. run function sacks:ui/row {i:585}
execute if score @s sack.fern matches 1.. run function sacks:ui/row {i:643}
execute if score @s sack.fire_coral matches 1.. run function sacks:ui/row {i:647}
execute if score @s sack.fire_coral_block matches 1.. run function sacks:ui/row {i:648}
execute if score @s sack.fire_coral_fan matches 1.. run function sacks:ui/row {i:649}
execute if score @s sack.firefly_bush matches 1.. run function sacks:ui/row {i:650}
execute if score @s sack.flowering_azalea matches 1.. run function sacks:ui/row {i:661}
execute if score @s sack.flowering_azalea_leaves matches 1.. run function sacks:ui/row {i:662}
execute if score @s sack.glistering_melon_slice matches 1.. run function sacks:ui/row {i:689}
execute if score @s sack.golden_dandelion matches 1.. run function sacks:ui/row {i:704}
execute if score @s sack.grass_block matches 1.. run function sacks:ui/row {i:717}
execute if score @s sack.hanging_roots matches 1.. run function sacks:ui/row {i:721}
execute if score @s sack.hay_block matches 1.. run function sacks:ui/row {i:750}
execute if score @s sack.honeycomb matches 1.. run function sacks:ui/row {i:758}
execute if score @s sack.honeycomb_block matches 1.. run function sacks:ui/row {i:759}
execute if score @s sack.horn_coral matches 1.. run function sacks:ui/row {i:762}
execute if score @s sack.horn_coral_block matches 1.. run function sacks:ui/row {i:763}
execute if score @s sack.horn_coral_fan matches 1.. run function sacks:ui/row {i:764}
execute if score @s sack.large_fern matches 1.. run function sacks:ui/row {i:809}
execute if score @s sack.leaf_litter matches 1.. run function sacks:ui/row {i:812}
execute if score @s sack.acacia_leaves matches 1.. run function sacks:ui/row {i:818}
execute if score @s sack.birch_leaves matches 1.. run function sacks:ui/row {i:819}
execute if score @s sack.cherry_leaves matches 1.. run function sacks:ui/row {i:820}
execute if score @s sack.dark_oak_leaves matches 1.. run function sacks:ui/row {i:821}
execute if score @s sack.jungle_leaves matches 1.. run function sacks:ui/row {i:822}
execute if score @s sack.mangrove_leaves matches 1.. run function sacks:ui/row {i:823}
execute if score @s sack.oak_leaves matches 1.. run function sacks:ui/row {i:824}
execute if score @s sack.pale_oak_leaves matches 1.. run function sacks:ui/row {i:825}
execute if score @s sack.spruce_leaves matches 1.. run function sacks:ui/row {i:826}
execute if score @s sack.lilac matches 1.. run function sacks:ui/row {i:831}
execute if score @s sack.lily_of_the_valley matches 1.. run function sacks:ui/row {i:832}
execute if score @s sack.lily_pad matches 1.. run function sacks:ui/row {i:833}
execute if score @s sack.melon matches 1.. run function sacks:ui/row {i:850}
execute if score @s sack.melon_seeds matches 1.. run function sacks:ui/row {i:851}
execute if score @s sack.moss_carpet matches 1.. run function sacks:ui/row {i:859}
execute if score @s sack.brown_mushroom matches 1.. run function sacks:ui/row {i:874}
execute if score @s sack.red_mushroom matches 1.. run function sacks:ui/row {i:875}
execute if score @s sack.brown_mushroom_block matches 1.. run function sacks:ui/row {i:876}
execute if score @s sack.red_mushroom_block matches 1.. run function sacks:ui/row {i:877}
execute if score @s sack.mushroom_stew matches 1.. run function sacks:ui/row {i:879}
execute if score @s sack.mycelium matches 1.. run function sacks:ui/row {i:904}
execute if score @s sack.nether_wart_block matches 1.. run function sacks:ui/row {i:921}
execute if score @s sack.crimson_nylium matches 1.. run function sacks:ui/row {i:939}
execute if score @s sack.warped_nylium matches 1.. run function sacks:ui/row {i:940}
execute if score @s sack.open_eyeblossom matches 1.. run function sacks:ui/row {i:946}
execute if score @s sack.blue_orchid matches 1.. run function sacks:ui/row {i:947}
execute if score @s sack.oxeye_daisy matches 1.. run function sacks:ui/row {i:948}
execute if score @s sack.pale_hanging_moss matches 1.. run function sacks:ui/row {i:971}
execute if score @s sack.pale_moss_block matches 1.. run function sacks:ui/row {i:972}
execute if score @s sack.pale_moss_carpet matches 1.. run function sacks:ui/row {i:973}
execute if score @s sack.peony matches 1.. run function sacks:ui/row {i:976}
execute if score @s sack.pink_petals matches 1.. run function sacks:ui/row {i:977}
execute if score @s sack.pitcher_plant matches 1.. run function sacks:ui/row {i:981}
execute if score @s sack.podzol matches 1.. run function sacks:ui/row {i:998}
execute if score @s sack.orange_poplar_leaves matches 1.. run function sacks:ui/row {i:1051}
execute if score @s sack.red_poplar_leaves matches 1.. run function sacks:ui/row {i:1052}
execute if score @s sack.yellow_poplar_leaves matches 1.. run function sacks:ui/row {i:1053}
execute if score @s sack.poplar_sapling matches 1.. run function sacks:ui/row {i:1058}
execute if score @s sack.poppy matches 1.. run function sacks:ui/row {i:1067}
execute if score @s sack.pumpkin_pie matches 1.. run function sacks:ui/row {i:1097}
execute if score @s sack.pumpkin_seeds matches 1.. run function sacks:ui/row {i:1098}
execute if score @s sack.crimson_roots matches 1.. run function sacks:ui/row {i:1134}
execute if score @s sack.mangrove_roots matches 1.. run function sacks:ui/row {i:1135}
execute if score @s sack.warped_roots matches 1.. run function sacks:ui/row {i:1136}
execute if score @s sack.rose_bush matches 1.. run function sacks:ui/row {i:1137}
execute if score @s sack.sculk matches 1.. run function sacks:ui/row {i:1150}
execute if score @s sack.sculk_catalyst matches 1.. run function sacks:ui/row {i:1151}
execute if score @s sack.sculk_sensor matches 1.. run function sacks:ui/row {i:1152}
execute if score @s sack.sculk_shrieker matches 1.. run function sacks:ui/row {i:1153}
execute if score @s sack.sculk_vein matches 1.. run function sacks:ui/row {i:1154}
execute if score @s sack.seagrass matches 1.. run function sacks:ui/row {i:1157}
execute if score @s sack.shelf_mushroom matches 1.. run function sacks:ui/row {i:1174}
execute if score @s sack.short_dry_grass matches 1.. run function sacks:ui/row {i:1176}
execute if score @s sack.short_grass matches 1.. run function sacks:ui/row {i:1177}
execute if score @s sack.small_dripleaf matches 1.. run function sacks:ui/row {i:1212}
execute if score @s sack.sniffer_egg matches 1.. run function sacks:ui/row {i:1226}
execute if score @s sack.sponge matches 1.. run function sacks:ui/row {i:1242}
execute if score @s sack.spore_blossom matches 1.. run function sacks:ui/row {i:1243}
execute if score @s sack.sunflower matches 1.. run function sacks:ui/row {i:1319}
execute if score @s sack.suspicious_gravel matches 1.. run function sacks:ui/row {i:1320}
execute if score @s sack.suspicious_sand matches 1.. run function sacks:ui/row {i:1321}
execute if score @s sack.tall_dry_grass matches 1.. run function sacks:ui/row {i:1326}
execute if score @s sack.tall_grass matches 1.. run function sacks:ui/row {i:1327}
execute if score @s sack.tube_coral matches 1.. run function sacks:ui/row {i:1372}
execute if score @s sack.tube_coral_block matches 1.. run function sacks:ui/row {i:1373}
execute if score @s sack.tube_coral_fan matches 1.. run function sacks:ui/row {i:1374}
execute if score @s sack.orange_tulip matches 1.. run function sacks:ui/row {i:1382}
execute if score @s sack.pink_tulip matches 1.. run function sacks:ui/row {i:1383}
execute if score @s sack.red_tulip matches 1.. run function sacks:ui/row {i:1384}
execute if score @s sack.white_tulip matches 1.. run function sacks:ui/row {i:1385}
execute if score @s sack.turtle_egg matches 1.. run function sacks:ui/row {i:1386}
execute if score @s sack.twisting_vines matches 1.. run function sacks:ui/row {i:1389}
execute if score @s sack.vine matches 1.. run function sacks:ui/row {i:1392}
execute if score @s sack.warped_wart_block matches 1.. run function sacks:ui/row {i:1395}
execute if score @s sack.weeping_vines matches 1.. run function sacks:ui/row {i:1473}
execute if score @s sack.wet_sponge matches 1.. run function sacks:ui/row {i:1474}
execute if score @s sack.wildflowers matches 1.. run function sacks:ui/row {i:1476}
execute if score @s sack.wither_rose matches 1.. run function sacks:ui/row {i:1478}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Vault","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 4"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
