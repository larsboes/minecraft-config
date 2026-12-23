# generated from sacks.manifest.ts - do not edit
execute if entity @s[tag=sacks.quiet] run return 0
execute unless score @s sack.u_mobs matches 1 run return run function sacks:view/up/mobs
scoreboard players set @s sack.last 16
data modify storage sacks:view d set value {"type":"minecraft:multi_action","title":[{"object":"atlas","sprite":"item/bone"},{"text":" Mob Drops","color":"red"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
scoreboard players set #pt sacks.calc 0
scoreboard players operation #pt sacks.calc += @s sack.rotten_flesh
scoreboard players operation #pt sacks.calc += @s sack.bone
scoreboard players operation #pt sacks.calc += @s sack.bone_meal
scoreboard players operation #pt sacks.calc += @s sack.string
scoreboard players operation #pt sacks.calc += @s sack.gunpowder
scoreboard players operation #pt sacks.calc += @s sack.spider_eye
scoreboard players operation #pt sacks.calc += @s sack.arrow
scoreboard players operation #pt sacks.calc += @s sack.slime_ball
scoreboard players operation #pt sacks.calc += @s sack.leather
scoreboard players operation #pt sacks.calc += @s sack.feather
scoreboard players operation #pt sacks.calc += @s sack.ender_pearl
scoreboard players operation #pt sacks.calc += @s sack.ink_sac
scoreboard players operation #pt sacks.calc += @s sack.phantom_membrane
scoreboard players operation #pt sacks.calc += @s sack.rabbit_hide
scoreboard players operation #v sacks.calc = #pt sacks.calc
function sacks:fmt
data modify storage sacks:arg total set from storage sacks:fmt out
scoreboard players operation #v sacks.calc = @s sack.cap
function sacks:fmt
data modify storage sacks:arg cap set from storage sacks:fmt out
execute if score #pt sacks.calc matches 1.. run function sacks:ui/part/page_status/mobs with storage sacks:arg
execute if score #pt sacks.calc matches 0 run data modify storage sacks:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nothing stored here yet. Pick up any of these and it goes into the sack.","color":"gray"},"width":300}
data modify storage sacks:arg empty set value []
scoreboard players set #empty sacks.calc 0
scoreboard players operation #q sacks.calc = @s sack.cap
scoreboard players operation #q sacks.calc /= #4 sacks.calc
scoreboard players operation #q sacks.calc *= #3 sacks.calc
execute if score @s sack.rotten_flesh matches 1.. run function sacks:ui/row {i:81}
execute unless score @s sack.rotten_flesh matches 1.. run data modify storage sacks:arg empty append value {"text":"\nRotten Flesh","color":"gray"}
execute unless score @s sack.rotten_flesh matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.bone matches 1.. run function sacks:ui/row {i:82}
execute unless score @s sack.bone matches 1.. run data modify storage sacks:arg empty append value {"text":"\nBone","color":"gray"}
execute unless score @s sack.bone matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.bone_meal matches 1.. run function sacks:ui/row {i:83}
execute unless score @s sack.bone_meal matches 1.. run data modify storage sacks:arg empty append value {"text":"\nBone Meal","color":"gray"}
execute unless score @s sack.bone_meal matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.string matches 1.. run function sacks:ui/row {i:84}
execute unless score @s sack.string matches 1.. run data modify storage sacks:arg empty append value {"text":"\nString","color":"gray"}
execute unless score @s sack.string matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.gunpowder matches 1.. run function sacks:ui/row {i:85}
execute unless score @s sack.gunpowder matches 1.. run data modify storage sacks:arg empty append value {"text":"\nGunpowder","color":"gray"}
execute unless score @s sack.gunpowder matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.spider_eye matches 1.. run function sacks:ui/row {i:86}
execute unless score @s sack.spider_eye matches 1.. run data modify storage sacks:arg empty append value {"text":"\nSpider Eye","color":"gray"}
execute unless score @s sack.spider_eye matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.arrow matches 1.. run function sacks:ui/row {i:87}
execute unless score @s sack.arrow matches 1.. run data modify storage sacks:arg empty append value {"text":"\nArrow","color":"gray"}
execute unless score @s sack.arrow matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.slime_ball matches 1.. run function sacks:ui/row {i:88}
execute unless score @s sack.slime_ball matches 1.. run data modify storage sacks:arg empty append value {"text":"\nSlime Ball","color":"gray"}
execute unless score @s sack.slime_ball matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.leather matches 1.. run function sacks:ui/row {i:89}
execute unless score @s sack.leather matches 1.. run data modify storage sacks:arg empty append value {"text":"\nLeather","color":"gray"}
execute unless score @s sack.leather matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.feather matches 1.. run function sacks:ui/row {i:90}
execute unless score @s sack.feather matches 1.. run data modify storage sacks:arg empty append value {"text":"\nFeather","color":"gray"}
execute unless score @s sack.feather matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.ender_pearl matches 1.. run function sacks:ui/row {i:91}
execute unless score @s sack.ender_pearl matches 1.. run data modify storage sacks:arg empty append value {"text":"\nEnder Pearl","color":"gray"}
execute unless score @s sack.ender_pearl matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.ink_sac matches 1.. run function sacks:ui/row {i:92}
execute unless score @s sack.ink_sac matches 1.. run data modify storage sacks:arg empty append value {"text":"\nInk Sac","color":"gray"}
execute unless score @s sack.ink_sac matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.phantom_membrane matches 1.. run function sacks:ui/row {i:93}
execute unless score @s sack.phantom_membrane matches 1.. run data modify storage sacks:arg empty append value {"text":"\nPhantom Membrane","color":"gray"}
execute unless score @s sack.phantom_membrane matches 1.. run scoreboard players add #empty sacks.calc 1
execute if score @s sack.rabbit_hide matches 1.. run function sacks:ui/row {i:94}
execute unless score @s sack.rabbit_hide matches 1.. run data modify storage sacks:arg empty append value {"text":"\nRabbit Hide","color":"gray"}
execute unless score @s sack.rabbit_hide matches 1.. run scoreboard players add #empty sacks.calc 1
execute store result storage sacks:arg e int 1 run scoreboard players get #empty sacks.calc
execute if score #empty sacks.calc matches 1.. run function sacks:ui/part/page_empty/mobs with storage sacks:arg
data modify storage sacks:view d.actions append value {"label":{"text":"‹ All pages","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 1"}}
data modify storage sacks:view d.actions append value {"label":{"text":"Store everything","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger sack.menu set 3"},"tooltip":{"text":"Banks every material you carry except what is in your hands, and everything in your inventory rows: plain items as counts, tools and other items with data in Gear. The hotbar stays.","color":"gray"}}
function sacks:ui/show with storage sacks:view
