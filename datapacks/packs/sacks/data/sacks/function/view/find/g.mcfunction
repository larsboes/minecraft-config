# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: G","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.acacia_fence_gate matches 1.. run function sacks:ui/row {i:630}
execute if score @s sack.acacia_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_fence_gate matches 1.. run function sacks:ui/row {i:631}
execute if score @s sack.bamboo_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_fence_gate matches 1.. run function sacks:ui/row {i:632}
execute if score @s sack.birch_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_glazed_terracotta matches 1.. run function sacks:ui/row {i:673}
execute if score @s sack.black_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_stained_glass matches 1.. run function sacks:ui/row {i:1245}
execute if score @s sack.black_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_stained_glass_pane matches 1.. run function sacks:ui/row {i:1261}
execute if score @s sack.black_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gold_block matches 1.. run function sacks:ui/row {i:697}
execute if score @s sack.gold_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raw_gold_block matches 1.. run function sacks:ui/row {i:1116}
execute if score @s sack.raw_gold_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_glazed_terracotta matches 1.. run function sacks:ui/row {i:674}
execute if score @s sack.blue_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_stained_glass matches 1.. run function sacks:ui/row {i:1246}
execute if score @s sack.blue_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_stained_glass_pane matches 1.. run function sacks:ui/row {i:1262}
execute if score @s sack.blue_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_glazed_terracotta matches 1.. run function sacks:ui/row {i:675}
execute if score @s sack.brown_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_stained_glass matches 1.. run function sacks:ui/row {i:1247}
execute if score @s sack.brown_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_stained_glass_pane matches 1.. run function sacks:ui/row {i:1263}
execute if score @s sack.brown_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_fence_gate matches 1.. run function sacks:ui/row {i:633}
execute if score @s sack.cherry_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_golem_statue matches 1.. run function sacks:ui/row {i:434}
execute if score @s sack.copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_grate matches 1.. run function sacks:ui/row {i:435}
execute if score @s sack.copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_fence_gate matches 1.. run function sacks:ui/row {i:634}
execute if score @s sack.crimson_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_glazed_terracotta matches 1.. run function sacks:ui/row {i:676}
execute if score @s sack.cyan_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_stained_glass matches 1.. run function sacks:ui/row {i:1248}
execute if score @s sack.cyan_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_stained_glass_pane matches 1.. run function sacks:ui/row {i:1264}
execute if score @s sack.cyan_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_fence_gate matches 1.. run function sacks:ui/row {i:635}
execute if score @s sack.dark_oak_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_gold_ore matches 1.. run function sacks:ui/row {i:517}
execute if score @s sack.deepslate_gold_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dried_ghast matches 1.. run function sacks:ui/row {i:562}
execute if score @s sack.dried_ghast matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.enchanted_golden_apple matches 1.. run function sacks:ui/row {i:590}
execute if score @s sack.enchanted_golden_apple matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_golem_statue matches 1.. run function sacks:ui/row {i:609}
execute if score @s sack.exposed_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_grate matches 1.. run function sacks:ui/row {i:610}
execute if score @s sack.exposed_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ghast_tear matches 1.. run function sacks:ui/row {i:669}
execute if score @s sack.ghast_tear matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gilded_blackstone matches 1.. run function sacks:ui/row {i:670}
execute if score @s sack.gilded_blackstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glass matches 1.. run function sacks:ui/row {i:29}
execute if score @s sack.glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glass_bottle matches 1.. run function sacks:ui/row {i:671}
execute if score @s sack.glass_bottle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glass_pane matches 1.. run function sacks:ui/row {i:672}
execute if score @s sack.glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glistering_melon_slice matches 1.. run function sacks:ui/row {i:689}
execute if score @s sack.glistering_melon_slice matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glow_berries matches 1.. run function sacks:ui/row {i:691}
execute if score @s sack.glow_berries matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glow_ink_sac matches 1.. run function sacks:ui/row {i:692}
execute if score @s sack.glow_ink_sac matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glow_item_frame matches 1.. run function sacks:ui/row {i:693}
execute if score @s sack.glow_item_frame matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glow_lichen matches 1.. run function sacks:ui/row {i:694}
execute if score @s sack.glow_lichen matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glowstone matches 1.. run function sacks:ui/row {i:695}
execute if score @s sack.glowstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glowstone_dust matches 1.. run function sacks:ui/row {i:100}
execute if score @s sack.glowstone_dust matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.goat_horn matches 1.. run function sacks:ui/row {i:696}
execute if score @s sack.goat_horn matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gold_ingot matches 1.. run function sacks:ui/row {i:27}
execute if score @s sack.gold_ingot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gold_nugget matches 1.. run function sacks:ui/row {i:25}
execute if score @s sack.gold_nugget matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gold_ore matches 1.. run function sacks:ui/row {i:698}
execute if score @s sack.gold_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_apple matches 1.. run function sacks:ui/row {i:699}
execute if score @s sack.golden_apple matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_axe matches 1.. run function sacks:ui/row {i:700}
execute if score @s sack.golden_axe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_boots matches 1.. run function sacks:ui/row {i:701}
execute if score @s sack.golden_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_carrot matches 1.. run function sacks:ui/row {i:702}
execute if score @s sack.golden_carrot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_chestplate matches 1.. run function sacks:ui/row {i:703}
execute if score @s sack.golden_chestplate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_dandelion matches 1.. run function sacks:ui/row {i:704}
execute if score @s sack.golden_dandelion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_helmet matches 1.. run function sacks:ui/row {i:705}
execute if score @s sack.golden_helmet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_hoe matches 1.. run function sacks:ui/row {i:706}
execute if score @s sack.golden_hoe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_horse_armor matches 1.. run function sacks:ui/row {i:707}
execute if score @s sack.golden_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_leggings matches 1.. run function sacks:ui/row {i:708}
execute if score @s sack.golden_leggings matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_nautilus_armor matches 1.. run function sacks:ui/row {i:709}
execute if score @s sack.golden_nautilus_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_pickaxe matches 1.. run function sacks:ui/row {i:710}
execute if score @s sack.golden_pickaxe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_shovel matches 1.. run function sacks:ui/row {i:711}
execute if score @s sack.golden_shovel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_spear matches 1.. run function sacks:ui/row {i:712}
execute if score @s sack.golden_spear matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_sword matches 1.. run function sacks:ui/row {i:713}
execute if score @s sack.golden_sword matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.granite matches 1.. run function sacks:ui/row {i:6}
execute if score @s sack.granite matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.granite_slab matches 1.. run function sacks:ui/row {i:714}
execute if score @s sack.granite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.granite_stairs matches 1.. run function sacks:ui/row {i:715}
execute if score @s sack.granite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.granite_wall matches 1.. run function sacks:ui/row {i:716}
execute if score @s sack.granite_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.grass_block matches 1.. run function sacks:ui/row {i:717}
execute if score @s sack.grass_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gravel matches 1.. run function sacks:ui/row {i:37}
execute if score @s sack.gravel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_banner matches 1.. run function sacks:ui/row {i:133}
execute if score @s sack.gray_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_bed matches 1.. run function sacks:ui/row {i:151}
execute if score @s sack.gray_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_bundle matches 1.. run function sacks:ui/row {i:214}
execute if score @s sack.gray_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_candle matches 1.. run function sacks:ui/row {i:257}
execute if score @s sack.gray_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_carpet matches 1.. run function sacks:ui/row {i:273}
execute if score @s sack.gray_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_concrete matches 1.. run function sacks:ui/row {i:356}
execute if score @s sack.gray_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_concrete_powder matches 1.. run function sacks:ui/row {i:372}
execute if score @s sack.gray_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_concrete_slab matches 1.. run function sacks:ui/row {i:388}
execute if score @s sack.gray_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_concrete_stairs matches 1.. run function sacks:ui/row {i:404}
execute if score @s sack.gray_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_cushion matches 1.. run function sacks:ui/row {i:466}
execute if score @s sack.gray_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_dye matches 1.. run function sacks:ui/row {i:571}
execute if score @s sack.gray_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_glazed_terracotta matches 1.. run function sacks:ui/row {i:677}
execute if score @s sack.gray_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_harness matches 1.. run function sacks:ui/row {i:738}
execute if score @s sack.gray_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_stained_glass matches 1.. run function sacks:ui/row {i:1249}
execute if score @s sack.gray_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_stained_glass_pane matches 1.. run function sacks:ui/row {i:1265}
execute if score @s sack.gray_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_terracotta matches 1.. run function sacks:ui/row {i:1333}
execute if score @s sack.gray_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_wool matches 1.. run function sacks:ui/row {i:1510}
execute if score @s sack.gray_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_wool_slab matches 1.. run function sacks:ui/row {i:1526}
execute if score @s sack.gray_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_wool_stairs matches 1.. run function sacks:ui/row {i:1542}
execute if score @s sack.gray_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_banner matches 1.. run function sacks:ui/row {i:134}
execute if score @s sack.green_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_bed matches 1.. run function sacks:ui/row {i:152}
execute if score @s sack.green_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_bundle matches 1.. run function sacks:ui/row {i:215}
execute if score @s sack.green_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_candle matches 1.. run function sacks:ui/row {i:258}
execute if score @s sack.green_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_carpet matches 1.. run function sacks:ui/row {i:274}
execute if score @s sack.green_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_concrete matches 1.. run function sacks:ui/row {i:357}
execute if score @s sack.green_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_concrete_powder matches 1.. run function sacks:ui/row {i:373}
execute if score @s sack.green_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_concrete_slab matches 1.. run function sacks:ui/row {i:389}
execute if score @s sack.green_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_concrete_stairs matches 1.. run function sacks:ui/row {i:405}
execute if score @s sack.green_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_cushion matches 1.. run function sacks:ui/row {i:467}
execute if score @s sack.green_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_dye matches 1.. run function sacks:ui/row {i:572}
execute if score @s sack.green_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_glazed_terracotta matches 1.. run function sacks:ui/row {i:678}
execute if score @s sack.green_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_harness matches 1.. run function sacks:ui/row {i:739}
execute if score @s sack.green_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_stained_glass matches 1.. run function sacks:ui/row {i:1250}
execute if score @s sack.green_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_stained_glass_pane matches 1.. run function sacks:ui/row {i:1266}
execute if score @s sack.green_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_terracotta matches 1.. run function sacks:ui/row {i:1334}
execute if score @s sack.green_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_wool matches 1.. run function sacks:ui/row {i:1511}
execute if score @s sack.green_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_wool_slab matches 1.. run function sacks:ui/row {i:1527}
execute if score @s sack.green_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_wool_stairs matches 1.. run function sacks:ui/row {i:1543}
execute if score @s sack.green_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.grindstone matches 1.. run function sacks:ui/row {i:718}
execute if score @s sack.grindstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gunpowder matches 1.. run function sacks:ui/row {i:85}
execute if score @s sack.gunpowder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.guster_pottery_sherd matches 1.. run function sacks:ui/row {i:720}
execute if score @s sack.guster_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_fence_gate matches 1.. run function sacks:ui/row {i:636}
execute if score @s sack.jungle_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_glazed_terracotta matches 1.. run function sacks:ui/row {i:679}
execute if score @s sack.light_blue_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_stained_glass matches 1.. run function sacks:ui/row {i:1251}
execute if score @s sack.light_blue_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_stained_glass_pane matches 1.. run function sacks:ui/row {i:1267}
execute if score @s sack.light_blue_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_banner matches 1.. run function sacks:ui/row {i:136}
execute if score @s sack.light_gray_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_bed matches 1.. run function sacks:ui/row {i:154}
execute if score @s sack.light_gray_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_bundle matches 1.. run function sacks:ui/row {i:217}
execute if score @s sack.light_gray_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_candle matches 1.. run function sacks:ui/row {i:260}
execute if score @s sack.light_gray_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_carpet matches 1.. run function sacks:ui/row {i:276}
execute if score @s sack.light_gray_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_concrete matches 1.. run function sacks:ui/row {i:359}
execute if score @s sack.light_gray_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_concrete_powder matches 1.. run function sacks:ui/row {i:375}
execute if score @s sack.light_gray_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_concrete_slab matches 1.. run function sacks:ui/row {i:391}
execute if score @s sack.light_gray_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_concrete_stairs matches 1.. run function sacks:ui/row {i:407}
execute if score @s sack.light_gray_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_cushion matches 1.. run function sacks:ui/row {i:469}
execute if score @s sack.light_gray_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_dye matches 1.. run function sacks:ui/row {i:574}
execute if score @s sack.light_gray_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_glazed_terracotta matches 1.. run function sacks:ui/row {i:680}
execute if score @s sack.light_gray_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_harness matches 1.. run function sacks:ui/row {i:741}
execute if score @s sack.light_gray_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_stained_glass matches 1.. run function sacks:ui/row {i:1252}
execute if score @s sack.light_gray_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_stained_glass_pane matches 1.. run function sacks:ui/row {i:1268}
execute if score @s sack.light_gray_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_terracotta matches 1.. run function sacks:ui/row {i:1336}
execute if score @s sack.light_gray_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_wool matches 1.. run function sacks:ui/row {i:1513}
execute if score @s sack.light_gray_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_wool_slab matches 1.. run function sacks:ui/row {i:1529}
execute if score @s sack.light_gray_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_wool_stairs matches 1.. run function sacks:ui/row {i:1545}
execute if score @s sack.light_gray_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_glazed_terracotta matches 1.. run function sacks:ui/row {i:681}
execute if score @s sack.lime_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_stained_glass matches 1.. run function sacks:ui/row {i:1253}
execute if score @s sack.lime_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_stained_glass_pane matches 1.. run function sacks:ui/row {i:1269}
execute if score @s sack.lime_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_glazed_terracotta matches 1.. run function sacks:ui/row {i:682}
execute if score @s sack.magenta_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_stained_glass matches 1.. run function sacks:ui/row {i:1254}
execute if score @s sack.magenta_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_stained_glass_pane matches 1.. run function sacks:ui/row {i:1270}
execute if score @s sack.magenta_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_fence_gate matches 1.. run function sacks:ui/row {i:637}
execute if score @s sack.mangrove_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_gold_ore matches 1.. run function sacks:ui/row {i:917}
execute if score @s sack.nether_gold_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_fence_gate matches 1.. run function sacks:ui/row {i:638}
execute if score @s sack.oak_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_glazed_terracotta matches 1.. run function sacks:ui/row {i:683}
execute if score @s sack.orange_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_stained_glass matches 1.. run function sacks:ui/row {i:1255}
execute if score @s sack.orange_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_stained_glass_pane matches 1.. run function sacks:ui/row {i:1271}
execute if score @s sack.orange_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_golem_statue matches 1.. run function sacks:ui/row {i:956}
execute if score @s sack.oxidized_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_grate matches 1.. run function sacks:ui/row {i:957}
execute if score @s sack.oxidized_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_fence_gate matches 1.. run function sacks:ui/row {i:639}
execute if score @s sack.pale_oak_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_glazed_terracotta matches 1.. run function sacks:ui/row {i:684}
execute if score @s sack.pink_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_stained_glass matches 1.. run function sacks:ui/row {i:1256}
execute if score @s sack.pink_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_stained_glass_pane matches 1.. run function sacks:ui/row {i:1272}
execute if score @s sack.pink_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_granite matches 1.. run function sacks:ui/row {i:1033}
execute if score @s sack.polished_granite matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_granite_slab matches 1.. run function sacks:ui/row {i:1034}
execute if score @s sack.polished_granite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_granite_stairs matches 1.. run function sacks:ui/row {i:1035}
execute if score @s sack.polished_granite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_fence_gate matches 1.. run function sacks:ui/row {i:1049}
execute if score @s sack.poplar_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_glazed_terracotta matches 1.. run function sacks:ui/row {i:685}
execute if score @s sack.purple_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_stained_glass matches 1.. run function sacks:ui/row {i:1257}
execute if score @s sack.purple_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_stained_glass_pane matches 1.. run function sacks:ui/row {i:1273}
execute if score @s sack.purple_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raw_gold matches 1.. run function sacks:ui/row {i:17}
execute if score @s sack.raw_gold matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_glazed_terracotta matches 1.. run function sacks:ui/row {i:686}
execute if score @s sack.red_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_stained_glass matches 1.. run function sacks:ui/row {i:1258}
execute if score @s sack.red_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_stained_glass_pane matches 1.. run function sacks:ui/row {i:1274}
execute if score @s sack.red_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.short_dry_grass matches 1.. run function sacks:ui/row {i:1176}
execute if score @s sack.short_dry_grass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.short_grass matches 1.. run function sacks:ui/row {i:1177}
execute if score @s sack.short_grass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_fence_gate matches 1.. run function sacks:ui/row {i:640}
execute if score @s sack.spruce_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.suspicious_gravel matches 1.. run function sacks:ui/row {i:1320}
execute if score @s sack.suspicious_gravel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tall_dry_grass matches 1.. run function sacks:ui/row {i:1326}
execute if score @s sack.tall_dry_grass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tall_grass matches 1.. run function sacks:ui/row {i:1327}
execute if score @s sack.tall_grass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tinted_glass matches 1.. run function sacks:ui/row {i:1346}
execute if score @s sack.tinted_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_fence_gate matches 1.. run function sacks:ui/row {i:641}
execute if score @s sack.warped_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_golem_statue matches 1.. run function sacks:ui/row {i:1404}
execute if score @s sack.waxed_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_grate matches 1.. run function sacks:ui/row {i:1405}
execute if score @s sack.waxed_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_golem_statue matches 1.. run function sacks:ui/row {i:1418}
execute if score @s sack.waxed_exposed_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_grate matches 1.. run function sacks:ui/row {i:1419}
execute if score @s sack.waxed_exposed_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_golem_statue matches 1.. run function sacks:ui/row {i:1434}
execute if score @s sack.waxed_oxidized_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_grate matches 1.. run function sacks:ui/row {i:1435}
execute if score @s sack.waxed_oxidized_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_golem_statue matches 1.. run function sacks:ui/row {i:1449}
execute if score @s sack.waxed_weathered_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_grate matches 1.. run function sacks:ui/row {i:1450}
execute if score @s sack.waxed_weathered_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_golem_statue matches 1.. run function sacks:ui/row {i:1465}
execute if score @s sack.weathered_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_grate matches 1.. run function sacks:ui/row {i:1466}
execute if score @s sack.weathered_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_glazed_terracotta matches 1.. run function sacks:ui/row {i:687}
execute if score @s sack.white_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_stained_glass matches 1.. run function sacks:ui/row {i:1259}
execute if score @s sack.white_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_stained_glass_pane matches 1.. run function sacks:ui/row {i:1275}
execute if score @s sack.white_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_glazed_terracotta matches 1.. run function sacks:ui/row {i:688}
execute if score @s sack.yellow_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_stained_glass matches 1.. run function sacks:ui/row {i:1260}
execute if score @s sack.yellow_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_stained_glass_pane matches 1.. run function sacks:ui/row {i:1276}
execute if score @s sack.yellow_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with G.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
