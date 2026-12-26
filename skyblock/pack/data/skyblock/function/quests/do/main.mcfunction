function skyblock:quests/sync
data modify storage skyblock:quests d set value {"type":"minecraft:multi_action","title":{"text":"Quest Book","color":"gold"},"columns":1,"pause":false,"body":[],"actions":[]}
scoreboard players set #done sq.calc 0
function skyblock:quests/next
function skyblock:quests/claim_button
scoreboard players set #n sq.calc 0
execute if score @s sq.crook matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.dirt matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.stone matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.hammer matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.sieve matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.iron matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.backpack matches 1.. run scoreboard players add #n sq.calc 1
execute store result storage skyblock:quests a.n int 1 run scoreboard players get #n sq.calc
scoreboard players set #r sq.calc 0
execute if score @s sq.crook matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.dirt matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.stone matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.hammer matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.sieve matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.iron matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.backpack matches 1 run scoreboard players add #r sq.calc 1
execute store result storage skyblock:quests a.r int 1 run scoreboard players get #r sq.calc
scoreboard players operation #done sq.calc += #n sq.calc
execute if score #r sq.calc matches 0 run function skyblock:quests/part/start with storage skyblock:quests a
execute if score #r sq.calc matches 1.. run function skyblock:quests/part/start_ready with storage skyblock:quests a
scoreboard players set #n sq.calc 0
execute if score @s sq.copper matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.pot matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.leather matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.island matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.soil matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.osmium matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.obsidian matches 1.. run scoreboard players add #n sq.calc 1
execute store result storage skyblock:quests a.n int 1 run scoreboard players get #n sq.calc
scoreboard players set #r sq.calc 0
execute if score @s sq.copper matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.pot matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.leather matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.island matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.soil matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.osmium matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.obsidian matches 1 run scoreboard players add #r sq.calc 1
execute store result storage skyblock:quests a.r int 1 run scoreboard players get #r sq.calc
scoreboard players operation #done sq.calc += #n sq.calc
execute if score #r sq.calc matches 0 run function skyblock:quests/part/garden with storage skyblock:quests a
execute if score #r sq.calc matches 1.. run function skyblock:quests/part/garden_ready with storage skyblock:quests a
scoreboard players set #n sq.calc 0
execute if score @s sq.terminal matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.auto_hammer matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.auto_sieve matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.power matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.infuser matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.steel matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.enrichment matches 1.. run scoreboard players add #n sq.calc 1
execute store result storage skyblock:quests a.n int 1 run scoreboard players get #n sq.calc
scoreboard players set #r sq.calc 0
execute if score @s sq.terminal matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.auto_hammer matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.auto_sieve matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.power matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.infuser matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.steel matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.enrichment matches 1 run scoreboard players add #r sq.calc 1
execute store result storage skyblock:quests a.r int 1 run scoreboard players get #r sq.calc
scoreboard players operation #done sq.calc += #n sq.calc
execute if score #r sq.calc matches 0 run function skyblock:quests/part/machines with storage skyblock:quests a
execute if score #r sq.calc matches 1.. run function skyblock:quests/part/machines_ready with storage skyblock:quests a
scoreboard players set #n sq.calc 0
execute if score @s sq.certus matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.cube matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.inscriber matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.controller matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.drive matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.autocraft matches 1.. run scoreboard players add #n sq.calc 1
execute store result storage skyblock:quests a.n int 1 run scoreboard players get #n sq.calc
scoreboard players set #r sq.calc 0
execute if score @s sq.certus matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.cube matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.inscriber matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.controller matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.drive matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.autocraft matches 1 run scoreboard players add #r sq.calc 1
execute store result storage skyblock:quests a.r int 1 run scoreboard players get #r sq.calc
scoreboard players operation #done sq.calc += #n sq.calc
execute if score #r sq.calc matches 0 run function skyblock:quests/part/network with storage skyblock:quests a
execute if score #r sq.calc matches 1.. run function skyblock:quests/part/network_ready with storage skyblock:quests a
scoreboard players set #n sq.calc 0
execute if score @s sq.ender matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.eye matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.living_soil matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.end_gate matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.end matches 1.. run scoreboard players add #n sq.calc 1
execute store result storage skyblock:quests a.n int 1 run scoreboard players get #n sq.calc
scoreboard players set #r sq.calc 0
execute if score @s sq.ender matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.eye matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.living_soil matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.end_gate matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.end matches 1 run scoreboard players add #r sq.calc 1
execute store result storage skyblock:quests a.r int 1 run scoreboard players get #r sq.calc
scoreboard players operation #done sq.calc += #n sq.calc
execute if score #r sq.calc matches 0 run function skyblock:quests/part/beyond with storage skyblock:quests a
execute if score #r sq.calc matches 1.. run function skyblock:quests/part/beyond_ready with storage skyblock:quests a
scoreboard players set #n sq.calc 0
execute if score @s sq.earth_core matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.life_core matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.machine_core matches 1.. run scoreboard players add #n sq.calc 1
execute if score @s sq.heart matches 1.. run scoreboard players add #n sq.calc 1
execute store result storage skyblock:quests a.n int 1 run scoreboard players get #n sq.calc
scoreboard players set #r sq.calc 0
execute if score @s sq.earth_core matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.life_core matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.machine_core matches 1 run scoreboard players add #r sq.calc 1
execute if score @s sq.heart matches 1 run scoreboard players add #r sq.calc 1
execute store result storage skyblock:quests a.r int 1 run scoreboard players get #r sq.calc
scoreboard players operation #done sq.calc += #n sq.calc
execute if score #r sq.calc matches 0 run function skyblock:quests/part/heart with storage skyblock:quests a
execute if score #r sq.calc matches 1.. run function skyblock:quests/part/heart_ready with storage skyblock:quests a
execute store result storage skyblock:quests a.done int 1 run scoreboard players get #done sq.calc
function skyblock:quests/total with storage skyblock:quests a
data modify storage skyblock:quests d.actions append value {"label":{"text":"Goal on screen: on or off","color":"gray"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests bar"}}
function skyblock:quests/show with storage skyblock:quests
