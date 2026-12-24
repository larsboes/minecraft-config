# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/spyglass_model"},{"text":" Find: F","color":"yellow"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
scoreboard players set #n sacks.calc 0
execute if score @s sack.acacia_fence matches 1.. run function sacks:ui/row {i:618}
execute if score @s sack.acacia_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.acacia_fence_gate matches 1.. run function sacks:ui/row {i:630}
execute if score @s sack.acacia_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_fence matches 1.. run function sacks:ui/row {i:619}
execute if score @s sack.bamboo_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bamboo_fence_gate matches 1.. run function sacks:ui/row {i:631}
execute if score @s sack.bamboo_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_fence matches 1.. run function sacks:ui/row {i:620}
execute if score @s sack.birch_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.birch_fence_gate matches 1.. run function sacks:ui/row {i:632}
execute if score @s sack.birch_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.blast_furnace matches 1.. run function sacks:ui/row {i:173}
execute if score @s sack.blast_furnace matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.brain_coral_fan matches 1.. run function sacks:ui/row {i:194}
execute if score @s sack.brain_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.bubble_coral_fan matches 1.. run function sacks:ui/row {i:207}
execute if score @s sack.bubble_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tropical_fish_bucket matches 1.. run function sacks:ui/row {i:1371}
execute if score @s sack.tropical_fish_bucket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cactus_flower matches 1.. run function sacks:ui/row {i:244}
execute if score @s sack.cactus_flower matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_fence matches 1.. run function sacks:ui/row {i:621}
execute if score @s sack.cherry_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.cherry_fence_gate matches 1.. run function sacks:ui/row {i:633}
execute if score @s sack.cherry_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chorus_flower matches 1.. run function sacks:ui/row {i:324}
execute if score @s sack.chorus_flower matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.chorus_fruit matches 1.. run function sacks:ui/row {i:108}
execute if score @s sack.chorus_fruit matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_fence matches 1.. run function sacks:ui/row {i:622}
execute if score @s sack.crimson_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_fence_gate matches 1.. run function sacks:ui/row {i:634}
execute if score @s sack.crimson_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.crimson_fungus matches 1.. run function sacks:ui/row {i:664}
execute if score @s sack.crimson_fungus matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_fence matches 1.. run function sacks:ui/row {i:623}
execute if score @s sack.dark_oak_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dark_oak_fence_gate matches 1.. run function sacks:ui/row {i:635}
execute if score @s sack.dark_oak_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_brain_coral_fan matches 1.. run function sacks:ui/row {i:494}
execute if score @s sack.dead_brain_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_bubble_coral_fan matches 1.. run function sacks:ui/row {i:497}
execute if score @s sack.dead_bubble_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_fire_coral matches 1.. run function sacks:ui/row {i:499}
execute if score @s sack.dead_fire_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_fire_coral_block matches 1.. run function sacks:ui/row {i:500}
execute if score @s sack.dead_fire_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_fire_coral_fan matches 1.. run function sacks:ui/row {i:501}
execute if score @s sack.dead_fire_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_horn_coral_fan matches 1.. run function sacks:ui/row {i:504}
execute if score @s sack.dead_horn_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.dead_tube_coral_fan matches 1.. run function sacks:ui/row {i:507}
execute if score @s sack.dead_tube_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.disc_fragment_5 matches 1.. run function sacks:ui/row {i:545}
execute if score @s sack.disc_fragment_5 matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.feather matches 1.. run function sacks:ui/row {i:90}
execute if score @s sack.feather matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.fermented_spider_eye matches 1.. run function sacks:ui/row {i:642}
execute if score @s sack.fermented_spider_eye matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.fern matches 1.. run function sacks:ui/row {i:643}
execute if score @s sack.fern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.field_masoned_banner_pattern matches 1.. run function sacks:ui/row {i:644}
execute if score @s sack.field_masoned_banner_pattern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.fire_charge matches 1.. run function sacks:ui/row {i:646}
execute if score @s sack.fire_charge matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.fire_coral matches 1.. run function sacks:ui/row {i:647}
execute if score @s sack.fire_coral matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.fire_coral_block matches 1.. run function sacks:ui/row {i:648}
execute if score @s sack.fire_coral_block matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.fire_coral_fan matches 1.. run function sacks:ui/row {i:649}
execute if score @s sack.fire_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.firefly_bush matches 1.. run function sacks:ui/row {i:650}
execute if score @s sack.firefly_bush matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.firework_rocket matches 1.. run function sacks:ui/row {i:651}
execute if score @s sack.firework_rocket matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.firework_star matches 1.. run function sacks:ui/row {i:652}
execute if score @s sack.firework_star matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.fishing_rod matches 1.. run function sacks:ui/row {i:653}
execute if score @s sack.fishing_rod matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.fletching_table matches 1.. run function sacks:ui/row {i:654}
execute if score @s sack.fletching_table matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flint matches 1.. run function sacks:ui/row {i:41}
execute if score @s sack.flint matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flint_and_steel matches 1.. run function sacks:ui/row {i:655}
execute if score @s sack.flint_and_steel matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flow_pottery_sherd matches 1.. run function sacks:ui/row {i:658}
execute if score @s sack.flow_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flower_pot matches 1.. run function sacks:ui/row {i:660}
execute if score @s sack.flower_pot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flowering_azalea matches 1.. run function sacks:ui/row {i:661}
execute if score @s sack.flowering_azalea matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.flowering_azalea_leaves matches 1.. run function sacks:ui/row {i:662}
execute if score @s sack.flowering_azalea_leaves matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.friend_pottery_sherd matches 1.. run function sacks:ui/row {i:663}
execute if score @s sack.friend_pottery_sherd matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.furnace matches 1.. run function sacks:ui/row {i:667}
execute if score @s sack.furnace matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.glow_item_frame matches 1.. run function sacks:ui/row {i:693}
execute if score @s sack.glow_item_frame matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.horn_coral_fan matches 1.. run function sacks:ui/row {i:764}
execute if score @s sack.horn_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.item_frame matches 1.. run function sacks:ui/row {i:801}
execute if score @s sack.item_frame matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_fence matches 1.. run function sacks:ui/row {i:624}
execute if score @s sack.jungle_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.jungle_fence_gate matches 1.. run function sacks:ui/row {i:636}
execute if score @s sack.jungle_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.large_fern matches 1.. run function sacks:ui/row {i:809}
execute if score @s sack.large_fern matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_fence matches 1.. run function sacks:ui/row {i:625}
execute if score @s sack.mangrove_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.mangrove_fence_gate matches 1.. run function sacks:ui/row {i:637}
execute if score @s sack.mangrove_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.furnace_minecart matches 1.. run function sacks:ui/row {i:668}
execute if score @s sack.furnace_minecart matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.nether_brick_fence matches 1.. run function sacks:ui/row {i:908}
execute if score @s sack.nether_brick_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_fence matches 1.. run function sacks:ui/row {i:626}
execute if score @s sack.oak_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.oak_fence_gate matches 1.. run function sacks:ui/row {i:638}
execute if score @s sack.oak_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.ochre_froglight matches 1.. run function sacks:ui/row {i:943}
execute if score @s sack.ochre_froglight matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_fence matches 1.. run function sacks:ui/row {i:627}
execute if score @s sack.pale_oak_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pale_oak_fence_gate matches 1.. run function sacks:ui/row {i:639}
execute if score @s sack.pale_oak_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.pearlescent_froglight matches 1.. run function sacks:ui/row {i:975}
execute if score @s sack.pearlescent_froglight matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_fence matches 1.. run function sacks:ui/row {i:1048}
execute if score @s sack.poplar_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.poplar_fence_gate matches 1.. run function sacks:ui/row {i:1049}
execute if score @s sack.poplar_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.popped_chorus_fruit matches 1.. run function sacks:ui/row {i:1066}
execute if score @s sack.popped_chorus_fruit matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.rabbit_foot matches 1.. run function sacks:ui/row {i:1110}
execute if score @s sack.rabbit_foot matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.rotten_flesh matches 1.. run function sacks:ui/row {i:81}
execute if score @s sack.rotten_flesh matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_fence matches 1.. run function sacks:ui/row {i:628}
execute if score @s sack.spruce_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.spruce_fence_gate matches 1.. run function sacks:ui/row {i:640}
execute if score @s sack.spruce_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tropical_fish matches 1.. run function sacks:ui/row {i:1370}
execute if score @s sack.tropical_fish matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.tube_coral_fan matches 1.. run function sacks:ui/row {i:1374}
execute if score @s sack.tube_coral_fan matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.verdant_froglight matches 1.. run function sacks:ui/row {i:1390}
execute if score @s sack.verdant_froglight matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_fence matches 1.. run function sacks:ui/row {i:629}
execute if score @s sack.warped_fence matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_fence_gate matches 1.. run function sacks:ui/row {i:641}
execute if score @s sack.warped_fence_gate matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_fungus matches 1.. run function sacks:ui/row {i:665}
execute if score @s sack.warped_fungus matches 1.. run scoreboard players add #n sacks.calc 1
execute if score @s sack.warped_fungus_on_a_stick matches 1.. run function sacks:ui/row {i:666}
execute if score @s sack.warped_fungus_on_a_stick matches 1.. run scoreboard players add #n sacks.calc 1
execute if score #n sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored with a word that starts with F.","color":"gray"},"width":300}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Letters","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 8"}}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Sack","color":"aqua"},"width":200,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
function sacks:ui/show with storage sacks:view
