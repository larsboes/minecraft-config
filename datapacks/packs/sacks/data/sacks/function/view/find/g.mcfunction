# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: G","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.acacia_fence_gate matches 1.. run function sacks:ui/row {i:623}
execute if score @s sack.acacia_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_fence_gate matches 1.. run function sacks:ui/row {i:624}
execute if score @s sack.bamboo_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_fence_gate matches 1.. run function sacks:ui/row {i:625}
execute if score @s sack.birch_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_glazed_terracotta matches 1.. run function sacks:ui/row {i:666}
execute if score @s sack.black_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_stained_glass matches 1.. run function sacks:ui/row {i:1218}
execute if score @s sack.black_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_stained_glass_pane matches 1.. run function sacks:ui/row {i:1234}
execute if score @s sack.black_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gold_block matches 1.. run function sacks:ui/row {i:690}
execute if score @s sack.gold_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raw_gold_block matches 1.. run function sacks:ui/row {i:1093}
execute if score @s sack.raw_gold_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_glazed_terracotta matches 1.. run function sacks:ui/row {i:667}
execute if score @s sack.blue_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_stained_glass matches 1.. run function sacks:ui/row {i:1219}
execute if score @s sack.blue_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_stained_glass_pane matches 1.. run function sacks:ui/row {i:1235}
execute if score @s sack.blue_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_glazed_terracotta matches 1.. run function sacks:ui/row {i:668}
execute if score @s sack.brown_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_stained_glass matches 1.. run function sacks:ui/row {i:1220}
execute if score @s sack.brown_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_stained_glass_pane matches 1.. run function sacks:ui/row {i:1236}
execute if score @s sack.brown_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_fence_gate matches 1.. run function sacks:ui/row {i:626}
execute if score @s sack.cherry_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_golem_statue matches 1.. run function sacks:ui/row {i:427}
execute if score @s sack.copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_grate matches 1.. run function sacks:ui/row {i:428}
execute if score @s sack.copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_fence_gate matches 1.. run function sacks:ui/row {i:627}
execute if score @s sack.crimson_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_glazed_terracotta matches 1.. run function sacks:ui/row {i:669}
execute if score @s sack.cyan_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_stained_glass matches 1.. run function sacks:ui/row {i:1221}
execute if score @s sack.cyan_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_stained_glass_pane matches 1.. run function sacks:ui/row {i:1237}
execute if score @s sack.cyan_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_fence_gate matches 1.. run function sacks:ui/row {i:628}
execute if score @s sack.dark_oak_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_gold_ore matches 1.. run function sacks:ui/row {i:510}
execute if score @s sack.deepslate_gold_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dried_ghast matches 1.. run function sacks:ui/row {i:555}
execute if score @s sack.dried_ghast matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.enchanted_golden_apple matches 1.. run function sacks:ui/row {i:583}
execute if score @s sack.enchanted_golden_apple matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_golem_statue matches 1.. run function sacks:ui/row {i:602}
execute if score @s sack.exposed_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.exposed_copper_grate matches 1.. run function sacks:ui/row {i:603}
execute if score @s sack.exposed_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ghast_tear matches 1.. run function sacks:ui/row {i:662}
execute if score @s sack.ghast_tear matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gilded_blackstone matches 1.. run function sacks:ui/row {i:663}
execute if score @s sack.gilded_blackstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glass matches 1.. run function sacks:ui/row {i:29}
execute if score @s sack.glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glass_bottle matches 1.. run function sacks:ui/row {i:664}
execute if score @s sack.glass_bottle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glass_pane matches 1.. run function sacks:ui/row {i:665}
execute if score @s sack.glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glistering_melon_slice matches 1.. run function sacks:ui/row {i:682}
execute if score @s sack.glistering_melon_slice matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glow_berries matches 1.. run function sacks:ui/row {i:684}
execute if score @s sack.glow_berries matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glow_ink_sac matches 1.. run function sacks:ui/row {i:685}
execute if score @s sack.glow_ink_sac matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glow_item_frame matches 1.. run function sacks:ui/row {i:686}
execute if score @s sack.glow_item_frame matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glow_lichen matches 1.. run function sacks:ui/row {i:687}
execute if score @s sack.glow_lichen matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glowstone matches 1.. run function sacks:ui/row {i:688}
execute if score @s sack.glowstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glowstone_dust matches 1.. run function sacks:ui/row {i:100}
execute if score @s sack.glowstone_dust matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.goat_horn matches 1.. run function sacks:ui/row {i:689}
execute if score @s sack.goat_horn matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gold_ingot matches 1.. run function sacks:ui/row {i:27}
execute if score @s sack.gold_ingot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gold_nugget matches 1.. run function sacks:ui/row {i:25}
execute if score @s sack.gold_nugget matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gold_ore matches 1.. run function sacks:ui/row {i:691}
execute if score @s sack.gold_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_apple matches 1.. run function sacks:ui/row {i:692}
execute if score @s sack.golden_apple matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_axe matches 1.. run function sacks:ui/row {i:693}
execute if score @s sack.golden_axe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_boots matches 1.. run function sacks:ui/row {i:694}
execute if score @s sack.golden_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_carrot matches 1.. run function sacks:ui/row {i:695}
execute if score @s sack.golden_carrot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_chestplate matches 1.. run function sacks:ui/row {i:696}
execute if score @s sack.golden_chestplate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_dandelion matches 1.. run function sacks:ui/row {i:697}
execute if score @s sack.golden_dandelion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_helmet matches 1.. run function sacks:ui/row {i:698}
execute if score @s sack.golden_helmet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_hoe matches 1.. run function sacks:ui/row {i:699}
execute if score @s sack.golden_hoe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_horse_armor matches 1.. run function sacks:ui/row {i:700}
execute if score @s sack.golden_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_leggings matches 1.. run function sacks:ui/row {i:701}
execute if score @s sack.golden_leggings matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_nautilus_armor matches 1.. run function sacks:ui/row {i:702}
execute if score @s sack.golden_nautilus_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_pickaxe matches 1.. run function sacks:ui/row {i:703}
execute if score @s sack.golden_pickaxe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_shovel matches 1.. run function sacks:ui/row {i:704}
execute if score @s sack.golden_shovel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_spear matches 1.. run function sacks:ui/row {i:705}
execute if score @s sack.golden_spear matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_sword matches 1.. run function sacks:ui/row {i:706}
execute if score @s sack.golden_sword matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.granite matches 1.. run function sacks:ui/row {i:6}
execute if score @s sack.granite matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.granite_slab matches 1.. run function sacks:ui/row {i:707}
execute if score @s sack.granite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.granite_stairs matches 1.. run function sacks:ui/row {i:708}
execute if score @s sack.granite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.granite_wall matches 1.. run function sacks:ui/row {i:709}
execute if score @s sack.granite_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.grass_block matches 1.. run function sacks:ui/row {i:710}
execute if score @s sack.grass_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gravel matches 1.. run function sacks:ui/row {i:37}
execute if score @s sack.gravel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_banner matches 1.. run function sacks:ui/row {i:133}
execute if score @s sack.gray_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_bed matches 1.. run function sacks:ui/row {i:151}
execute if score @s sack.gray_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_bundle matches 1.. run function sacks:ui/row {i:213}
execute if score @s sack.gray_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_candle matches 1.. run function sacks:ui/row {i:252}
execute if score @s sack.gray_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_carpet matches 1.. run function sacks:ui/row {i:268}
execute if score @s sack.gray_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_concrete matches 1.. run function sacks:ui/row {i:349}
execute if score @s sack.gray_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_concrete_powder matches 1.. run function sacks:ui/row {i:365}
execute if score @s sack.gray_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_concrete_slab matches 1.. run function sacks:ui/row {i:381}
execute if score @s sack.gray_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_concrete_stairs matches 1.. run function sacks:ui/row {i:397}
execute if score @s sack.gray_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_cushion matches 1.. run function sacks:ui/row {i:459}
execute if score @s sack.gray_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_dye matches 1.. run function sacks:ui/row {i:564}
execute if score @s sack.gray_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_glazed_terracotta matches 1.. run function sacks:ui/row {i:670}
execute if score @s sack.gray_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_harness matches 1.. run function sacks:ui/row {i:731}
execute if score @s sack.gray_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_stained_glass matches 1.. run function sacks:ui/row {i:1222}
execute if score @s sack.gray_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_stained_glass_pane matches 1.. run function sacks:ui/row {i:1238}
execute if score @s sack.gray_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_terracotta matches 1.. run function sacks:ui/row {i:1306}
execute if score @s sack.gray_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_wool matches 1.. run function sacks:ui/row {i:1483}
execute if score @s sack.gray_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_wool_slab matches 1.. run function sacks:ui/row {i:1499}
execute if score @s sack.gray_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_wool_stairs matches 1.. run function sacks:ui/row {i:1515}
execute if score @s sack.gray_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_banner matches 1.. run function sacks:ui/row {i:134}
execute if score @s sack.green_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_bed matches 1.. run function sacks:ui/row {i:152}
execute if score @s sack.green_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_bundle matches 1.. run function sacks:ui/row {i:214}
execute if score @s sack.green_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_candle matches 1.. run function sacks:ui/row {i:253}
execute if score @s sack.green_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_carpet matches 1.. run function sacks:ui/row {i:269}
execute if score @s sack.green_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_concrete matches 1.. run function sacks:ui/row {i:350}
execute if score @s sack.green_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_concrete_powder matches 1.. run function sacks:ui/row {i:366}
execute if score @s sack.green_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_concrete_slab matches 1.. run function sacks:ui/row {i:382}
execute if score @s sack.green_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_concrete_stairs matches 1.. run function sacks:ui/row {i:398}
execute if score @s sack.green_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_cushion matches 1.. run function sacks:ui/row {i:460}
execute if score @s sack.green_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_dye matches 1.. run function sacks:ui/row {i:565}
execute if score @s sack.green_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_glazed_terracotta matches 1.. run function sacks:ui/row {i:671}
execute if score @s sack.green_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_harness matches 1.. run function sacks:ui/row {i:732}
execute if score @s sack.green_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_stained_glass matches 1.. run function sacks:ui/row {i:1223}
execute if score @s sack.green_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_stained_glass_pane matches 1.. run function sacks:ui/row {i:1239}
execute if score @s sack.green_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_terracotta matches 1.. run function sacks:ui/row {i:1307}
execute if score @s sack.green_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_wool matches 1.. run function sacks:ui/row {i:1484}
execute if score @s sack.green_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_wool_slab matches 1.. run function sacks:ui/row {i:1500}
execute if score @s sack.green_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_wool_stairs matches 1.. run function sacks:ui/row {i:1516}
execute if score @s sack.green_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.grindstone matches 1.. run function sacks:ui/row {i:711}
execute if score @s sack.grindstone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gunpowder matches 1.. run function sacks:ui/row {i:85}
execute if score @s sack.gunpowder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.guster_pottery_sherd matches 1.. run function sacks:ui/row {i:713}
execute if score @s sack.guster_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_fence_gate matches 1.. run function sacks:ui/row {i:629}
execute if score @s sack.jungle_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_glazed_terracotta matches 1.. run function sacks:ui/row {i:672}
execute if score @s sack.light_blue_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_stained_glass matches 1.. run function sacks:ui/row {i:1224}
execute if score @s sack.light_blue_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_stained_glass_pane matches 1.. run function sacks:ui/row {i:1240}
execute if score @s sack.light_blue_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_banner matches 1.. run function sacks:ui/row {i:136}
execute if score @s sack.light_gray_banner matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_bed matches 1.. run function sacks:ui/row {i:154}
execute if score @s sack.light_gray_bed matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_bundle matches 1.. run function sacks:ui/row {i:216}
execute if score @s sack.light_gray_bundle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_candle matches 1.. run function sacks:ui/row {i:255}
execute if score @s sack.light_gray_candle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_carpet matches 1.. run function sacks:ui/row {i:271}
execute if score @s sack.light_gray_carpet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_concrete matches 1.. run function sacks:ui/row {i:352}
execute if score @s sack.light_gray_concrete matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_concrete_powder matches 1.. run function sacks:ui/row {i:368}
execute if score @s sack.light_gray_concrete_powder matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_concrete_slab matches 1.. run function sacks:ui/row {i:384}
execute if score @s sack.light_gray_concrete_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_concrete_stairs matches 1.. run function sacks:ui/row {i:400}
execute if score @s sack.light_gray_concrete_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_cushion matches 1.. run function sacks:ui/row {i:462}
execute if score @s sack.light_gray_cushion matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_dye matches 1.. run function sacks:ui/row {i:567}
execute if score @s sack.light_gray_dye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_glazed_terracotta matches 1.. run function sacks:ui/row {i:673}
execute if score @s sack.light_gray_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_harness matches 1.. run function sacks:ui/row {i:734}
execute if score @s sack.light_gray_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_stained_glass matches 1.. run function sacks:ui/row {i:1225}
execute if score @s sack.light_gray_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_stained_glass_pane matches 1.. run function sacks:ui/row {i:1241}
execute if score @s sack.light_gray_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_terracotta matches 1.. run function sacks:ui/row {i:1309}
execute if score @s sack.light_gray_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_wool matches 1.. run function sacks:ui/row {i:1486}
execute if score @s sack.light_gray_wool matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_wool_slab matches 1.. run function sacks:ui/row {i:1502}
execute if score @s sack.light_gray_wool_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_wool_stairs matches 1.. run function sacks:ui/row {i:1518}
execute if score @s sack.light_gray_wool_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_glazed_terracotta matches 1.. run function sacks:ui/row {i:674}
execute if score @s sack.lime_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_stained_glass matches 1.. run function sacks:ui/row {i:1226}
execute if score @s sack.lime_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_stained_glass_pane matches 1.. run function sacks:ui/row {i:1242}
execute if score @s sack.lime_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_glazed_terracotta matches 1.. run function sacks:ui/row {i:675}
execute if score @s sack.magenta_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_stained_glass matches 1.. run function sacks:ui/row {i:1227}
execute if score @s sack.magenta_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_stained_glass_pane matches 1.. run function sacks:ui/row {i:1243}
execute if score @s sack.magenta_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_fence_gate matches 1.. run function sacks:ui/row {i:630}
execute if score @s sack.mangrove_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_gold_ore matches 1.. run function sacks:ui/row {i:906}
execute if score @s sack.nether_gold_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_fence_gate matches 1.. run function sacks:ui/row {i:631}
execute if score @s sack.oak_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_glazed_terracotta matches 1.. run function sacks:ui/row {i:676}
execute if score @s sack.orange_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_stained_glass matches 1.. run function sacks:ui/row {i:1228}
execute if score @s sack.orange_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_stained_glass_pane matches 1.. run function sacks:ui/row {i:1244}
execute if score @s sack.orange_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_golem_statue matches 1.. run function sacks:ui/row {i:945}
execute if score @s sack.oxidized_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oxidized_copper_grate matches 1.. run function sacks:ui/row {i:946}
execute if score @s sack.oxidized_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_fence_gate matches 1.. run function sacks:ui/row {i:632}
execute if score @s sack.pale_oak_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_glazed_terracotta matches 1.. run function sacks:ui/row {i:677}
execute if score @s sack.pink_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_stained_glass matches 1.. run function sacks:ui/row {i:1229}
execute if score @s sack.pink_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_stained_glass_pane matches 1.. run function sacks:ui/row {i:1245}
execute if score @s sack.pink_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_granite matches 1.. run function sacks:ui/row {i:1010}
execute if score @s sack.polished_granite matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_granite_slab matches 1.. run function sacks:ui/row {i:1011}
execute if score @s sack.polished_granite_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.polished_granite_stairs matches 1.. run function sacks:ui/row {i:1012}
execute if score @s sack.polished_granite_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_fence_gate matches 1.. run function sacks:ui/row {i:1026}
execute if score @s sack.poplar_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_glazed_terracotta matches 1.. run function sacks:ui/row {i:678}
execute if score @s sack.purple_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_stained_glass matches 1.. run function sacks:ui/row {i:1230}
execute if score @s sack.purple_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_stained_glass_pane matches 1.. run function sacks:ui/row {i:1246}
execute if score @s sack.purple_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raw_gold matches 1.. run function sacks:ui/row {i:17}
execute if score @s sack.raw_gold matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_glazed_terracotta matches 1.. run function sacks:ui/row {i:679}
execute if score @s sack.red_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_stained_glass matches 1.. run function sacks:ui/row {i:1231}
execute if score @s sack.red_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_stained_glass_pane matches 1.. run function sacks:ui/row {i:1247}
execute if score @s sack.red_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.short_dry_grass matches 1.. run function sacks:ui/row {i:1153}
execute if score @s sack.short_dry_grass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.short_grass matches 1.. run function sacks:ui/row {i:1154}
execute if score @s sack.short_grass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_fence_gate matches 1.. run function sacks:ui/row {i:633}
execute if score @s sack.spruce_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.suspicious_gravel matches 1.. run function sacks:ui/row {i:1293}
execute if score @s sack.suspicious_gravel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tall_dry_grass matches 1.. run function sacks:ui/row {i:1299}
execute if score @s sack.tall_dry_grass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tall_grass matches 1.. run function sacks:ui/row {i:1300}
execute if score @s sack.tall_grass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tinted_glass matches 1.. run function sacks:ui/row {i:1319}
execute if score @s sack.tinted_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_fence_gate matches 1.. run function sacks:ui/row {i:634}
execute if score @s sack.warped_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_golem_statue matches 1.. run function sacks:ui/row {i:1377}
execute if score @s sack.waxed_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_copper_grate matches 1.. run function sacks:ui/row {i:1378}
execute if score @s sack.waxed_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_golem_statue matches 1.. run function sacks:ui/row {i:1391}
execute if score @s sack.waxed_exposed_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_exposed_copper_grate matches 1.. run function sacks:ui/row {i:1392}
execute if score @s sack.waxed_exposed_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_golem_statue matches 1.. run function sacks:ui/row {i:1407}
execute if score @s sack.waxed_oxidized_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_oxidized_copper_grate matches 1.. run function sacks:ui/row {i:1408}
execute if score @s sack.waxed_oxidized_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_golem_statue matches 1.. run function sacks:ui/row {i:1422}
execute if score @s sack.waxed_weathered_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.waxed_weathered_copper_grate matches 1.. run function sacks:ui/row {i:1423}
execute if score @s sack.waxed_weathered_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_golem_statue matches 1.. run function sacks:ui/row {i:1438}
execute if score @s sack.weathered_copper_golem_statue matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.weathered_copper_grate matches 1.. run function sacks:ui/row {i:1439}
execute if score @s sack.weathered_copper_grate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_glazed_terracotta matches 1.. run function sacks:ui/row {i:680}
execute if score @s sack.white_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_stained_glass matches 1.. run function sacks:ui/row {i:1232}
execute if score @s sack.white_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_stained_glass_pane matches 1.. run function sacks:ui/row {i:1248}
execute if score @s sack.white_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_glazed_terracotta matches 1.. run function sacks:ui/row {i:681}
execute if score @s sack.yellow_glazed_terracotta matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_stained_glass matches 1.. run function sacks:ui/row {i:1233}
execute if score @s sack.yellow_stained_glass matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_stained_glass_pane matches 1.. run function sacks:ui/row {i:1249}
execute if score @s sack.yellow_stained_glass_pane matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with G.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
