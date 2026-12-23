# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
scoreboard players set @s sack.last 15
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/wheat"},{"text":" Harvest","color":"gold"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players set #pt sacks.calc 0
scoreboard players operation #pt sacks.calc += @s sack.wheat
scoreboard players operation #pt sacks.calc += @s sack.wheat_seeds
scoreboard players operation #pt sacks.calc += @s sack.carrot
scoreboard players operation #pt sacks.calc += @s sack.potato
scoreboard players operation #pt sacks.calc += @s sack.poisonous_potato
scoreboard players operation #pt sacks.calc += @s sack.beetroot
scoreboard players operation #pt sacks.calc += @s sack.beetroot_seeds
scoreboard players operation #pt sacks.calc += @s sack.sugar_cane
scoreboard players operation #pt sacks.calc += @s sack.melon_slice
scoreboard players operation #pt sacks.calc += @s sack.pumpkin
scoreboard players operation #pt sacks.calc += @s sack.cocoa_beans
scoreboard players operation #pt sacks.calc += @s sack.sweet_berries
scoreboard players operation #pt sacks.calc += @s sack.kelp
scoreboard players operation #pt sacks.calc += @s sack.bamboo
scoreboard players operation #pt sacks.calc += @s sack.cactus
scoreboard players operation #pt sacks.calc += @s sack.egg
scoreboard players operation #v sacks.calc = #pt sacks.calc
function sacks:fmt
data modify storage sacks:arg total set from storage sacks:fmt out
scoreboard players operation #v sacks.calc = @s sack.cap
function sacks:fmt
data modify storage sacks:arg cap set from storage sacks:fmt out
execute if score #pt sacks.calc matches 1.. run function sacks:ui/part/page_status/harvest with storage sacks:arg
execute if score #pt sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored here yet. Pick up any of these and it goes into the sack.","color":"gray"},"width":300}
data modify storage sacks:arg empty set value []
scoreboard players set #empty sacks.calc 0
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
execute if score @s sack.wheat matches 1.. run function sacks:ui/row {i:65}
execute unless score @s sack.wheat matches 1.. run data modify storage sacks:arg empty append value {"text":"\nWheat","color":"gray"}
execute unless score @s sack.wheat matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.wheat_seeds matches 1.. run function sacks:ui/row {i:66}
execute unless score @s sack.wheat_seeds matches 1.. run data modify storage sacks:arg empty append value {"text":"\nWheat Seeds","color":"gray"}
execute unless score @s sack.wheat_seeds matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.carrot matches 1.. run function sacks:ui/row {i:67}
execute unless score @s sack.carrot matches 1.. run data modify storage sacks:arg empty append value {"text":"\nCarrot","color":"gray"}
execute unless score @s sack.carrot matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.potato matches 1.. run function sacks:ui/row {i:68}
execute unless score @s sack.potato matches 1.. run data modify storage sacks:arg empty append value {"text":"\nPotato","color":"gray"}
execute unless score @s sack.potato matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.poisonous_potato matches 1.. run function sacks:ui/row {i:69}
execute unless score @s sack.poisonous_potato matches 1.. run data modify storage sacks:arg empty append value {"text":"\nPoisonous Potato","color":"gray"}
execute unless score @s sack.poisonous_potato matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.beetroot matches 1.. run function sacks:ui/row {i:70}
execute unless score @s sack.beetroot matches 1.. run data modify storage sacks:arg empty append value {"text":"\nBeetroot","color":"gray"}
execute unless score @s sack.beetroot matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.beetroot_seeds matches 1.. run function sacks:ui/row {i:71}
execute unless score @s sack.beetroot_seeds matches 1.. run data modify storage sacks:arg empty append value {"text":"\nBeetroot Seeds","color":"gray"}
execute unless score @s sack.beetroot_seeds matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.sugar_cane matches 1.. run function sacks:ui/row {i:72}
execute unless score @s sack.sugar_cane matches 1.. run data modify storage sacks:arg empty append value {"text":"\nSugar Cane","color":"gray"}
execute unless score @s sack.sugar_cane matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.melon_slice matches 1.. run function sacks:ui/row {i:73}
execute unless score @s sack.melon_slice matches 1.. run data modify storage sacks:arg empty append value {"text":"\nMelon Slice","color":"gray"}
execute unless score @s sack.melon_slice matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.pumpkin matches 1.. run function sacks:ui/row {i:74}
execute unless score @s sack.pumpkin matches 1.. run data modify storage sacks:arg empty append value {"text":"\nPumpkin","color":"gray"}
execute unless score @s sack.pumpkin matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.cocoa_beans matches 1.. run function sacks:ui/row {i:75}
execute unless score @s sack.cocoa_beans matches 1.. run data modify storage sacks:arg empty append value {"text":"\nCocoa Beans","color":"gray"}
execute unless score @s sack.cocoa_beans matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.sweet_berries matches 1.. run function sacks:ui/row {i:76}
execute unless score @s sack.sweet_berries matches 1.. run data modify storage sacks:arg empty append value {"text":"\nSweet Berries","color":"gray"}
execute unless score @s sack.sweet_berries matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.kelp matches 1.. run function sacks:ui/row {i:77}
execute unless score @s sack.kelp matches 1.. run data modify storage sacks:arg empty append value {"text":"\nKelp","color":"gray"}
execute unless score @s sack.kelp matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.bamboo matches 1.. run function sacks:ui/row {i:78}
execute unless score @s sack.bamboo matches 1.. run data modify storage sacks:arg empty append value {"text":"\nBamboo","color":"gray"}
execute unless score @s sack.bamboo matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.cactus matches 1.. run function sacks:ui/row {i:79}
execute unless score @s sack.cactus matches 1.. run data modify storage sacks:arg empty append value {"text":"\nCactus","color":"gray"}
execute unless score @s sack.cactus matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.egg matches 1.. run function sacks:ui/row {i:80}
execute unless score @s sack.egg matches 1.. run data modify storage sacks:arg empty append value {"text":"\nEgg","color":"gray"}
execute unless score @s sack.egg matches 1.. run scoreboard players add #empty sacks.calc 1
execute store result storage sacks:arg e int 1 run scoreboard players get #empty sacks.calc
execute if score #empty sacks.calc matches 1.. run function sacks:ui/part/page_empty/harvest with storage sacks:arg
data modify storage sacks:view d.actions append value {"label":{"text":"‹ All pages","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
