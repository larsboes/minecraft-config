# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: I","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.iron_block matches 1.. run function sacks:ui/row {i:785}
execute if score @s sack.iron_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raw_iron_block matches 1.. run function sacks:ui/row {i:1117}
execute if score @s sack.raw_iron_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blue_ice matches 1.. run function sacks:ui/row {i:771}
execute if score @s sack.blue_ice matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bordure_indented_banner_pattern matches 1.. run function sacks:ui/row {i:189}
execute if score @s sack.bordure_indented_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brittle_ice matches 1.. run function sacks:ui/row {i:203}
execute if score @s sack.brittle_ice matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_packed_ice matches 1.. run function sacks:ui/row {i:313}
execute if score @s sack.chiseled_packed_ice matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_ingot matches 1.. run function sacks:ui/row {i:28}
execute if score @s sack.copper_ingot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.deepslate_iron_ore matches 1.. run function sacks:ui/row {i:518}
execute if score @s sack.deepslate_iron_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glow_ink_sac matches 1.. run function sacks:ui/row {i:692}
execute if score @s sack.glow_ink_sac matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glow_item_frame matches 1.. run function sacks:ui/row {i:693}
execute if score @s sack.glow_item_frame matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gold_ingot matches 1.. run function sacks:ui/row {i:27}
execute if score @s sack.gold_ingot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ice matches 1.. run function sacks:ui/row {i:772}
execute if score @s sack.ice matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ice_ball matches 1.. run function sacks:ui/row {i:773}
execute if score @s sack.ice_ball matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ice_crystal matches 1.. run function sacks:ui/row {i:774}
execute if score @s sack.ice_crystal matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.icicle matches 1.. run function sacks:ui/row {i:775}
execute if score @s sack.icicle matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_chiseled_stone_bricks matches 1.. run function sacks:ui/row {i:776}
execute if score @s sack.infested_chiseled_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_cobblestone matches 1.. run function sacks:ui/row {i:777}
execute if score @s sack.infested_cobblestone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_cracked_stone_bricks matches 1.. run function sacks:ui/row {i:778}
execute if score @s sack.infested_cracked_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_deepslate matches 1.. run function sacks:ui/row {i:779}
execute if score @s sack.infested_deepslate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_mossy_stone_bricks matches 1.. run function sacks:ui/row {i:780}
execute if score @s sack.infested_mossy_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_stone matches 1.. run function sacks:ui/row {i:781}
execute if score @s sack.infested_stone matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.infested_stone_bricks matches 1.. run function sacks:ui/row {i:782}
execute if score @s sack.infested_stone_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ink_sac matches 1.. run function sacks:ui/row {i:92}
execute if score @s sack.ink_sac matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_axe matches 1.. run function sacks:ui/row {i:783}
execute if score @s sack.iron_axe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_bars matches 1.. run function sacks:ui/row {i:784}
execute if score @s sack.iron_bars matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_boots matches 1.. run function sacks:ui/row {i:786}
execute if score @s sack.iron_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_chain matches 1.. run function sacks:ui/row {i:787}
execute if score @s sack.iron_chain matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_chestplate matches 1.. run function sacks:ui/row {i:788}
execute if score @s sack.iron_chestplate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_door matches 1.. run function sacks:ui/row {i:789}
execute if score @s sack.iron_door matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_helmet matches 1.. run function sacks:ui/row {i:790}
execute if score @s sack.iron_helmet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_hoe matches 1.. run function sacks:ui/row {i:791}
execute if score @s sack.iron_hoe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_horse_armor matches 1.. run function sacks:ui/row {i:792}
execute if score @s sack.iron_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_ingot matches 1.. run function sacks:ui/row {i:26}
execute if score @s sack.iron_ingot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_leggings matches 1.. run function sacks:ui/row {i:793}
execute if score @s sack.iron_leggings matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_nautilus_armor matches 1.. run function sacks:ui/row {i:794}
execute if score @s sack.iron_nautilus_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_nugget matches 1.. run function sacks:ui/row {i:24}
execute if score @s sack.iron_nugget matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_ore matches 1.. run function sacks:ui/row {i:795}
execute if score @s sack.iron_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_pickaxe matches 1.. run function sacks:ui/row {i:796}
execute if score @s sack.iron_pickaxe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_shovel matches 1.. run function sacks:ui/row {i:797}
execute if score @s sack.iron_shovel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_spear matches 1.. run function sacks:ui/row {i:798}
execute if score @s sack.iron_spear matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_sword matches 1.. run function sacks:ui/row {i:799}
execute if score @s sack.iron_sword matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_trapdoor matches 1.. run function sacks:ui/row {i:800}
execute if score @s sack.iron_trapdoor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.item_frame matches 1.. run function sacks:ui/row {i:801}
execute if score @s sack.item_frame matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_ingot matches 1.. run function sacks:ui/row {i:929}
execute if score @s sack.netherite_ingot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.packed_ice matches 1.. run function sacks:ui/row {i:964}
execute if score @s sack.packed_ice matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.packed_ice_brick_slab matches 1.. run function sacks:ui/row {i:965}
execute if score @s sack.packed_ice_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.packed_ice_brick_stairs matches 1.. run function sacks:ui/row {i:966}
execute if score @s sack.packed_ice_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.packed_ice_brick_wall matches 1.. run function sacks:ui/row {i:967}
execute if score @s sack.packed_ice_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.packed_ice_bricks matches 1.. run function sacks:ui/row {i:968}
execute if score @s sack.packed_ice_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.raw_iron matches 1.. run function sacks:ui/row {i:16}
execute if score @s sack.raw_iron matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with I.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
