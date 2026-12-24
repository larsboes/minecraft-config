# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 69
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/bread"},{"text":" Food & Potions","color":"gold"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players set #pt sacks.calc 0
scoreboard players operation #pt sacks.calc += @s sack.baked_potato
scoreboard players operation #pt sacks.calc += @s sack.beef
scoreboard players operation #pt sacks.calc += @s sack.beetroot_soup
scoreboard players operation #pt sacks.calc += @s sack.bread
scoreboard players operation #pt sacks.calc += @s sack.cake
scoreboard players operation #pt sacks.calc += @s sack.chicken
scoreboard players operation #pt sacks.calc += @s sack.cod
scoreboard players operation #pt sacks.calc += @s sack.cooked_beef
scoreboard players operation #pt sacks.calc += @s sack.cooked_chicken
scoreboard players operation #pt sacks.calc += @s sack.cooked_cod
scoreboard players operation #pt sacks.calc += @s sack.cooked_mutton
scoreboard players operation #pt sacks.calc += @s sack.cooked_porkchop
scoreboard players operation #pt sacks.calc += @s sack.cooked_rabbit
scoreboard players operation #pt sacks.calc += @s sack.cooked_salmon
scoreboard players operation #pt sacks.calc += @s sack.cookie
scoreboard players operation #pt sacks.calc += @s sack.enchanted_golden_apple
scoreboard players operation #pt sacks.calc += @s sack.experience_bottle
scoreboard players operation #pt sacks.calc += @s sack.glass_bottle
scoreboard players operation #pt sacks.calc += @s sack.glow_berries
scoreboard players operation #pt sacks.calc += @s sack.golden_apple
scoreboard players operation #pt sacks.calc += @s sack.golden_carrot
scoreboard players operation #pt sacks.calc += @s sack.honey_bottle
scoreboard players operation #pt sacks.calc += @s sack.lingering_potion
scoreboard players operation #pt sacks.calc += @s sack.music_disc_lava_chicken
scoreboard players operation #pt sacks.calc += @s sack.mutton
scoreboard players operation #pt sacks.calc += @s sack.ominous_bottle
scoreboard players operation #pt sacks.calc += @s sack.popped_chorus_fruit
scoreboard players operation #pt sacks.calc += @s sack.porkchop
scoreboard players operation #pt sacks.calc += @s sack.potion
scoreboard players operation #pt sacks.calc += @s sack.pufferfish
scoreboard players operation #pt sacks.calc += @s sack.rabbit
scoreboard players operation #pt sacks.calc += @s sack.rabbit_foot
scoreboard players operation #pt sacks.calc += @s sack.rabbit_stew
scoreboard players operation #pt sacks.calc += @s sack.salmon
scoreboard players operation #pt sacks.calc += @s sack.splash_potion
scoreboard players operation #pt sacks.calc += @s sack.sugar
scoreboard players operation #pt sacks.calc += @s sack.suspicious_stew
scoreboard players operation #pt sacks.calc += @s sack.tropical_fish
scoreboard players operation #v sacks.calc = #pt sacks.calc
function sacks:fmt
data modify storage sacks:arg total set from storage sacks:fmt out
execute if score #pt sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored here yet. Store everything or Import fills it.","color":"gray"},"width":300}
execute if score #pt sacks.calc matches 1.. run function sacks:ui/part/vault_group_status/v_food with storage sacks:arg
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
execute if score @s sack.baked_potato matches 1.. run function sacks:ui/row {i:128}
execute if score @s sack.beef matches 1.. run function sacks:ui/row {i:164}
execute if score @s sack.beetroot_soup matches 1.. run function sacks:ui/row {i:166}
execute if score @s sack.bread matches 1.. run function sacks:ui/row {i:195}
execute if score @s sack.cake matches 1.. run function sacks:ui/row {i:245}
execute if score @s sack.chicken matches 1.. run function sacks:ui/row {i:306}
execute if score @s sack.cod matches 1.. run function sacks:ui/row {i:347}
execute if score @s sack.cooked_beef matches 1.. run function sacks:ui/row {i:417}
execute if score @s sack.cooked_chicken matches 1.. run function sacks:ui/row {i:418}
execute if score @s sack.cooked_cod matches 1.. run function sacks:ui/row {i:419}
execute if score @s sack.cooked_mutton matches 1.. run function sacks:ui/row {i:420}
execute if score @s sack.cooked_porkchop matches 1.. run function sacks:ui/row {i:421}
execute if score @s sack.cooked_rabbit matches 1.. run function sacks:ui/row {i:422}
execute if score @s sack.cooked_salmon matches 1.. run function sacks:ui/row {i:423}
execute if score @s sack.cookie matches 1.. run function sacks:ui/row {i:424}
execute if score @s sack.enchanted_golden_apple matches 1.. run function sacks:ui/row {i:590}
execute if score @s sack.experience_bottle matches 1.. run function sacks:ui/row {i:600}
execute if score @s sack.glass_bottle matches 1.. run function sacks:ui/row {i:671}
execute if score @s sack.glow_berries matches 1.. run function sacks:ui/row {i:691}
execute if score @s sack.golden_apple matches 1.. run function sacks:ui/row {i:699}
execute if score @s sack.golden_carrot matches 1.. run function sacks:ui/row {i:702}
execute if score @s sack.honey_bottle matches 1.. run function sacks:ui/row {i:757}
execute if score @s sack.lingering_potion matches 1.. run function sacks:ui/row {i:834}
execute if score @s sack.music_disc_lava_chicken matches 1.. run function sacks:ui/row {i:891}
execute if score @s sack.mutton matches 1.. run function sacks:ui/row {i:903}
execute if score @s sack.ominous_bottle matches 1.. run function sacks:ui/row {i:944}
execute if score @s sack.popped_chorus_fruit matches 1.. run function sacks:ui/row {i:1066}
execute if score @s sack.porkchop matches 1.. run function sacks:ui/row {i:1068}
execute if score @s sack.potion matches 1.. run function sacks:ui/row {i:1070}
execute if score @s sack.pufferfish matches 1.. run function sacks:ui/row {i:1095}
execute if score @s sack.rabbit matches 1.. run function sacks:ui/row {i:1109}
execute if score @s sack.rabbit_foot matches 1.. run function sacks:ui/row {i:1110}
execute if score @s sack.rabbit_stew matches 1.. run function sacks:ui/row {i:1111}
execute if score @s sack.salmon matches 1.. run function sacks:ui/row {i:1139}
execute if score @s sack.splash_potion matches 1.. run function sacks:ui/row {i:1241}
execute if score @s sack.sugar matches 1.. run function sacks:ui/row {i:1308}
execute if score @s sack.suspicious_stew matches 1.. run function sacks:ui/row {i:1322}
execute if score @s sack.tropical_fish matches 1.. run function sacks:ui/row {i:1370}
data modify storage sacks:view d.actions append value {"label":{"text":"‹ Vault","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 4"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
