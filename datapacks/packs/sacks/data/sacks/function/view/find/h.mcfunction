# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: H","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.acacia_hanging_sign matches 1.. run function sacks:ui/row {i:715}
execute if score @s sack.acacia_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_hanging_sign matches 1.. run function sacks:ui/row {i:716}
execute if score @s sack.bamboo_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_hanging_sign matches 1.. run function sacks:ui/row {i:717}
execute if score @s sack.birch_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.black_harness matches 1.. run function sacks:ui/row {i:727}
execute if score @s sack.black_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_harness matches 1.. run function sacks:ui/row {i:728}
execute if score @s sack.blue_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brown_harness matches 1.. run function sacks:ui/row {i:729}
execute if score @s sack.brown_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chainmail_helmet matches 1.. run function sacks:ui/row {i:287}
execute if score @s sack.chainmail_helmet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_hanging_sign matches 1.. run function sacks:ui/row {i:718}
execute if score @s sack.cherry_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_helmet matches 1.. run function sacks:ui/row {i:429}
execute if score @s sack.copper_helmet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_hoe matches 1.. run function sacks:ui/row {i:430}
execute if score @s sack.copper_hoe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_horse_armor matches 1.. run function sacks:ui/row {i:431}
execute if score @s sack.copper_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.creaking_heart matches 1.. run function sacks:ui/row {i:451}
execute if score @s sack.creaking_heart matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.creeper_head matches 1.. run function sacks:ui/row {i:453}
execute if score @s sack.creeper_head matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_hanging_sign matches 1.. run function sacks:ui/row {i:719}
execute if score @s sack.crimson_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_hyphae matches 1.. run function sacks:ui/row {i:760}
execute if score @s sack.crimson_hyphae matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cyan_harness matches 1.. run function sacks:ui/row {i:730}
execute if score @s sack.cyan_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_hanging_sign matches 1.. run function sacks:ui/row {i:720}
execute if score @s sack.dark_oak_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_horn_coral matches 1.. run function sacks:ui/row {i:495}
execute if score @s sack.dead_horn_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_horn_coral_block matches 1.. run function sacks:ui/row {i:496}
execute if score @s sack.dead_horn_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_horn_coral_fan matches 1.. run function sacks:ui/row {i:497}
execute if score @s sack.dead_horn_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_helmet matches 1.. run function sacks:ui/row {i:525}
execute if score @s sack.diamond_helmet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_hoe matches 1.. run function sacks:ui/row {i:526}
execute if score @s sack.diamond_hoe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_horse_armor matches 1.. run function sacks:ui/row {i:527}
execute if score @s sack.diamond_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dragon_head matches 1.. run function sacks:ui/row {i:554}
execute if score @s sack.dragon_head matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.goat_horn matches 1.. run function sacks:ui/row {i:689}
execute if score @s sack.goat_horn matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_helmet matches 1.. run function sacks:ui/row {i:698}
execute if score @s sack.golden_helmet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_hoe matches 1.. run function sacks:ui/row {i:699}
execute if score @s sack.golden_hoe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_horse_armor matches 1.. run function sacks:ui/row {i:700}
execute if score @s sack.golden_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gray_harness matches 1.. run function sacks:ui/row {i:731}
execute if score @s sack.gray_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.green_harness matches 1.. run function sacks:ui/row {i:732}
execute if score @s sack.green_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.hanging_roots matches 1.. run function sacks:ui/row {i:714}
execute if score @s sack.hanging_roots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.hay_block matches 1.. run function sacks:ui/row {i:743}
execute if score @s sack.hay_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.heart_of_the_sea matches 1.. run function sacks:ui/row {i:744}
execute if score @s sack.heart_of_the_sea matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.heart_pottery_sherd matches 1.. run function sacks:ui/row {i:745}
execute if score @s sack.heart_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.heartbreak_pottery_sherd matches 1.. run function sacks:ui/row {i:746}
execute if score @s sack.heartbreak_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.heavy_core matches 1.. run function sacks:ui/row {i:747}
execute if score @s sack.heavy_core matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.heavy_weighted_pressure_plate matches 1.. run function sacks:ui/row {i:748}
execute if score @s sack.heavy_weighted_pressure_plate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.honey_block matches 1.. run function sacks:ui/row {i:749}
execute if score @s sack.honey_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.honey_bottle matches 1.. run function sacks:ui/row {i:750}
execute if score @s sack.honey_bottle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.honeycomb matches 1.. run function sacks:ui/row {i:751}
execute if score @s sack.honeycomb matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.honeycomb_block matches 1.. run function sacks:ui/row {i:752}
execute if score @s sack.honeycomb_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.hopper matches 1.. run function sacks:ui/row {i:753}
execute if score @s sack.hopper matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.horn_coral matches 1.. run function sacks:ui/row {i:755}
execute if score @s sack.horn_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.horn_coral_block matches 1.. run function sacks:ui/row {i:756}
execute if score @s sack.horn_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.horn_coral_fan matches 1.. run function sacks:ui/row {i:757}
execute if score @s sack.horn_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.howl_pottery_sherd matches 1.. run function sacks:ui/row {i:759}
execute if score @s sack.howl_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_helmet matches 1.. run function sacks:ui/row {i:780}
execute if score @s sack.iron_helmet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_hoe matches 1.. run function sacks:ui/row {i:781}
execute if score @s sack.iron_hoe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_horse_armor matches 1.. run function sacks:ui/row {i:782}
execute if score @s sack.iron_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_hanging_sign matches 1.. run function sacks:ui/row {i:721}
execute if score @s sack.jungle_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.leather_horse_armor matches 1.. run function sacks:ui/row {i:806}
execute if score @s sack.leather_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_blue_harness matches 1.. run function sacks:ui/row {i:733}
execute if score @s sack.light_blue_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.light_gray_harness matches 1.. run function sacks:ui/row {i:734}
execute if score @s sack.light_gray_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.lime_harness matches 1.. run function sacks:ui/row {i:735}
execute if score @s sack.lime_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.magenta_harness matches 1.. run function sacks:ui/row {i:736}
execute if score @s sack.magenta_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_hanging_sign matches 1.. run function sacks:ui/row {i:722}
execute if score @s sack.mangrove_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.hopper_minecart matches 1.. run function sacks:ui/row {i:754}
execute if score @s sack.hopper_minecart matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_helmet matches 1.. run function sacks:ui/row {i:915}
execute if score @s sack.netherite_helmet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_hoe matches 1.. run function sacks:ui/row {i:916}
execute if score @s sack.netherite_hoe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_horse_armor matches 1.. run function sacks:ui/row {i:917}
execute if score @s sack.netherite_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_hanging_sign matches 1.. run function sacks:ui/row {i:723}
execute if score @s sack.oak_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.orange_harness matches 1.. run function sacks:ui/row {i:737}
execute if score @s sack.orange_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_hanging_moss matches 1.. run function sacks:ui/row {i:956}
execute if score @s sack.pale_hanging_moss matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_hanging_sign matches 1.. run function sacks:ui/row {i:724}
execute if score @s sack.pale_oak_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.piglin_head matches 1.. run function sacks:ui/row {i:964}
execute if score @s sack.piglin_head matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pink_harness matches 1.. run function sacks:ui/row {i:738}
execute if score @s sack.pink_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.player_head matches 1.. run function sacks:ui/row {i:981}
execute if score @s sack.player_head matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_hanging_sign matches 1.. run function sacks:ui/row {i:1027}
execute if score @s sack.poplar_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.purple_harness matches 1.. run function sacks:ui/row {i:739}
execute if score @s sack.purple_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.rabbit_hide matches 1.. run function sacks:ui/row {i:94}
execute if score @s sack.rabbit_hide matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_harness matches 1.. run function sacks:ui/row {i:740}
execute if score @s sack.red_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_hanging_sign matches 1.. run function sacks:ui/row {i:725}
execute if score @s sack.spruce_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stone_hoe matches 1.. run function sacks:ui/row {i:1271}
execute if score @s sack.stone_hoe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_crimson_hyphae matches 1.. run function sacks:ui/row {i:761}
execute if score @s sack.stripped_crimson_hyphae matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.stripped_warped_hyphae matches 1.. run function sacks:ui/row {i:762}
execute if score @s sack.stripped_warped_hyphae matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.swamp_hut_map matches 1.. run function sacks:ui/row {i:1296}
execute if score @s sack.swamp_hut_map matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tripwire_hook matches 1.. run function sacks:ui/row {i:1342}
execute if score @s sack.tripwire_hook matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_hanging_sign matches 1.. run function sacks:ui/row {i:726}
execute if score @s sack.warped_hanging_sign matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_hyphae matches 1.. run function sacks:ui/row {i:763}
execute if score @s sack.warped_hyphae matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.white_harness matches 1.. run function sacks:ui/row {i:741}
execute if score @s sack.white_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.wooden_hoe matches 1.. run function sacks:ui/row {i:1473}
execute if score @s sack.wooden_hoe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.yellow_harness matches 1.. run function sacks:ui/row {i:742}
execute if score @s sack.yellow_harness matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.zombie_head matches 1.. run function sacks:ui/row {i:1529}
execute if score @s sack.zombie_head matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with H.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
