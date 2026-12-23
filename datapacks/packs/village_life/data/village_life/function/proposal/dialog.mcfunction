execute if score #atlas vl matches 1 run return 0
tag @e[type=minecraft:marker,tag=vl.mine] remove vl.mine
scoreboard players operation #pid vl = @s vl.pid
execute as @e[type=minecraft:marker,tag=vl.proposal] if score @s vl.pid = #pid vl run tag @s add vl.mine
execute unless entity @e[type=minecraft:marker,tag=vl.mine,limit=1] run return 0
function village_life:proposal/where
execute store result storage village_life:arg n int 1 run scoreboard players get @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.count
execute store result storage village_life:arg r int 1 run scoreboard players get @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.radius
data modify storage village_life:arg style set value "a spruce bell post with a deepslate-tile roof"
execute if score @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.style matches 1 run data modify storage village_life:arg style set value "a spruce bell post with a deepslate-tile roof"
execute if score @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.style matches 2 run data modify storage village_life:arg style set value "an oak bell post with a cobblestone roof"
execute if score @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.style matches 3 run data modify storage village_life:arg style set value "a dark oak bell post with a stone-brick roof"
execute if entity @s[tag=vl.modui] run return run function village_life:proposal/mod
data modify storage village_life:view d set value {"type":"minecraft:multi_action","title":["",{"object":"atlas","sprite":"item/bell"}," ",{"text":"A village is forming","color":"gold"}],"columns":2,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
function village_life:ui/part/proposal_intro with storage village_life:arg
execute if score @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.kind matches 1 run function village_life:ui/part/proposal_spot with storage village_life:arg
execute if score @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.kind matches 2 run function village_life:ui/part/proposal_bell with storage village_life:arg
execute if score @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.kind matches 3 run data modify storage village_life:view d.body append value {"type":"minecraft:plain_message","contents":[{"text":"There is no flat, open spot near the middle of the homes. Stand where the bell post should go and choose ","color":"gray"},{"text":"Build it where I stand","color":"white"},{"text":".","color":"gray"}],"width":300}
execute if score @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.kind matches 1 run function village_life:ui/part/build_button with storage village_life:arg
execute if score @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.kind matches 1 run data modify storage village_life:view d.actions append value {"label":{"text":"Show another spot","color":"aqua"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 4"},"tooltip":{"text":"Rules out this spot and shows the next best one.","color":"gray"}}
execute if score @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.kind matches 2 run data modify storage village_life:view d.actions append value {"label":{"text":"Make it the village bell","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 7"}}
execute if score @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.kind matches 1 run data modify storage village_life:view d.actions append value {"label":{"text":"Build it where I stand","color":"white"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 5"},"tooltip":{"text":"Needs 3×3 flat ground and 5 blocks of air where you stand.","color":"gray"}}
execute if score @e[type=minecraft:marker,tag=vl.mine,limit=1] vl.kind matches 3 run data modify storage village_life:view d.actions append value {"label":{"text":"Build it where I stand","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 5"},"tooltip":{"text":"Needs 3×3 flat ground and 5 blocks of air where you stand.","color":"gray"}}
data modify storage village_life:view d.actions append value {"label":{"text":"Not now","color":"gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 6"},"tooltip":{"text":"Asks again in 1 day(s).","color":"gray"}}
function village_life:ui/show with storage village_life:view
