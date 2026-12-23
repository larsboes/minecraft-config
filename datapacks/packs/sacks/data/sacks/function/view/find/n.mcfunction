# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: N","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.bee_nest matches 1.. run function sacks:ui/row {i:163}
execute if score @s sack.bee_nest matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_block matches 1.. run function sacks:ui/row {i:923}
execute if score @s sack.netherite_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chiseled_nether_bricks matches 1.. run function sacks:ui/row {i:312}
execute if score @s sack.chiseled_nether_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_nautilus_armor matches 1.. run function sacks:ui/row {i:441}
execute if score @s sack.copper_nautilus_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.copper_nugget matches 1.. run function sacks:ui/row {i:442}
execute if score @s sack.copper_nugget matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cracked_nether_bricks matches 1.. run function sacks:ui/row {i:453}
execute if score @s sack.cracked_nether_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_nylium matches 1.. run function sacks:ui/row {i:939}
execute if score @s sack.crimson_nylium matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.diamond_nautilus_armor matches 1.. run function sacks:ui/row {i:536}
execute if score @s sack.diamond_nautilus_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.gold_nugget matches 1.. run function sacks:ui/row {i:25}
execute if score @s sack.gold_nugget matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.golden_nautilus_armor matches 1.. run function sacks:ui/row {i:709}
execute if score @s sack.golden_nautilus_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_nautilus_armor matches 1.. run function sacks:ui/row {i:794}
execute if score @s sack.iron_nautilus_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.iron_nugget matches 1.. run function sacks:ui/row {i:24}
execute if score @s sack.iron_nugget matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.name_tag matches 1.. run function sacks:ui/row {i:905}
execute if score @s sack.name_tag matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nautilus_shell matches 1.. run function sacks:ui/row {i:906}
execute if score @s sack.nautilus_shell matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick matches 1.. run function sacks:ui/row {i:907}
execute if score @s sack.nether_brick matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick_fence matches 1.. run function sacks:ui/row {i:908}
execute if score @s sack.nether_brick_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick_slab matches 1.. run function sacks:ui/row {i:909}
execute if score @s sack.nether_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick_stairs matches 1.. run function sacks:ui/row {i:911}
execute if score @s sack.nether_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick_wall matches 1.. run function sacks:ui/row {i:913}
execute if score @s sack.nether_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_bricks matches 1.. run function sacks:ui/row {i:915}
execute if score @s sack.nether_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_gold_ore matches 1.. run function sacks:ui/row {i:917}
execute if score @s sack.nether_gold_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.quartz matches 1.. run function sacks:ui/row {i:99}
execute if score @s sack.quartz matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_quartz_ore matches 1.. run function sacks:ui/row {i:918}
execute if score @s sack.nether_quartz_ore matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_sprouts matches 1.. run function sacks:ui/row {i:919}
execute if score @s sack.nether_sprouts matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_star matches 1.. run function sacks:ui/row {i:920}
execute if score @s sack.nether_star matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_wart matches 1.. run function sacks:ui/row {i:103}
execute if score @s sack.nether_wart matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_wart_block matches 1.. run function sacks:ui/row {i:921}
execute if score @s sack.nether_wart_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_axe matches 1.. run function sacks:ui/row {i:922}
execute if score @s sack.netherite_axe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_boots matches 1.. run function sacks:ui/row {i:924}
execute if score @s sack.netherite_boots matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_chestplate matches 1.. run function sacks:ui/row {i:925}
execute if score @s sack.netherite_chestplate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_helmet matches 1.. run function sacks:ui/row {i:926}
execute if score @s sack.netherite_helmet matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_hoe matches 1.. run function sacks:ui/row {i:927}
execute if score @s sack.netherite_hoe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_horse_armor matches 1.. run function sacks:ui/row {i:928}
execute if score @s sack.netherite_horse_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_ingot matches 1.. run function sacks:ui/row {i:929}
execute if score @s sack.netherite_ingot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_leggings matches 1.. run function sacks:ui/row {i:930}
execute if score @s sack.netherite_leggings matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_nautilus_armor matches 1.. run function sacks:ui/row {i:931}
execute if score @s sack.netherite_nautilus_armor matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_pickaxe matches 1.. run function sacks:ui/row {i:932}
execute if score @s sack.netherite_pickaxe matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_scrap matches 1.. run function sacks:ui/row {i:933}
execute if score @s sack.netherite_scrap matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_shovel matches 1.. run function sacks:ui/row {i:934}
execute if score @s sack.netherite_shovel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_spear matches 1.. run function sacks:ui/row {i:935}
execute if score @s sack.netherite_spear matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherite_sword matches 1.. run function sacks:ui/row {i:936}
execute if score @s sack.netherite_sword matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.netherrack matches 1.. run function sacks:ui/row {i:14}
execute if score @s sack.netherrack matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.note_block matches 1.. run function sacks:ui/row {i:938}
execute if score @s sack.note_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_nether_brick_slab matches 1.. run function sacks:ui/row {i:910}
execute if score @s sack.red_nether_brick_slab matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_nether_brick_stairs matches 1.. run function sacks:ui/row {i:912}
execute if score @s sack.red_nether_brick_stairs matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_nether_brick_wall matches 1.. run function sacks:ui/row {i:914}
execute if score @s sack.red_nether_brick_wall matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.red_nether_bricks matches 1.. run function sacks:ui/row {i:916}
execute if score @s sack.red_nether_bricks matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_nylium matches 1.. run function sacks:ui/row {i:940}
execute if score @s sack.warped_nylium matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with N.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
