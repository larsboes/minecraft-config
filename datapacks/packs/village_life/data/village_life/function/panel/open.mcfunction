execute if score #atlas vl matches 1 run return 0
function village_life:village/refresh
function village_life:request/have
execute if entity @s[tag=vl.modui] run return run function village_life:panel/mod
function village_life:panel/begin with storage village_life:arg
execute if score #level vl matches 1 run function village_life:panel/next_1
execute if score #level vl matches 2 run function village_life:panel/next_2
execute if score #level vl matches 3 run function village_life:panel/next_3
execute if score #level vl matches 4 run function village_life:panel/next_4
execute if score #level vl matches 5 run function village_life:panel/next_5
execute if score #level vl matches 6 run data modify storage village_life:view d.body append value {"type":"minecraft:plain_message","contents":[{"text":"Grand Haven","color":"yellow","bold":true},{"text":"  level 6 of 6","color":"gray"},{"text":"\nThe highest level. Your villagers give their best.","color":"gray"}],"width":300}
execute store result storage village_life:arg villagers int 1 run scoreboard players get #villagers vl
execute store result storage village_life:arg workers int 1 run scoreboard players get #workers vl
execute store result storage village_life:arg homeless int 1 run scoreboard players get #homeless vl
execute store result storage village_life:arg guards int 1 run scoreboard players get #guards vl
execute store result storage village_life:arg r int 1 run scoreboard players get #radius vl
function village_life:ui/part/people with storage village_life:arg
data modify storage village_life:view jobs set value [""]
execute if score #c_farmer vl matches 1.. run function village_life:panel/job_farmer
execute if score #c_fisherman vl matches 1.. run function village_life:panel/job_fisherman
execute if score #c_shepherd vl matches 1.. run function village_life:panel/job_shepherd
execute if score #c_butcher vl matches 1.. run function village_life:panel/job_butcher
execute if score #c_leatherworker vl matches 1.. run function village_life:panel/job_leatherworker
execute if score #c_toolsmith vl matches 1.. run function village_life:panel/job_toolsmith
execute if score #c_armorer vl matches 1.. run function village_life:panel/job_armorer
execute if score #c_weaponsmith vl matches 1.. run function village_life:panel/job_weaponsmith
execute if score #c_fletcher vl matches 1.. run function village_life:panel/job_fletcher
execute if score #c_cleric vl matches 1.. run function village_life:panel/job_cleric
execute if score #c_librarian vl matches 1.. run function village_life:panel/job_librarian
execute if score #c_cartographer vl matches 1.. run function village_life:panel/job_cartographer
execute if score #c_mason vl matches 1.. run function village_life:panel/job_mason
execute if score #workers vl matches 1.. run data modify storage village_life:view d.body append value {"type":"minecraft:plain_message","contents":"","width":300}
execute if score #workers vl matches 1.. run data modify storage village_life:view d.body[-1].contents set from storage village_life:view jobs
execute if score #workers vl matches 0 run data modify storage village_life:view d.body append value {"type":"minecraft:plain_message","contents":{"text":"Nobody works yet. Put workstations (composter, barrel, smithing table…) near the beds.","color":"gray"},"width":300}
execute store result storage village_life:arg days int 1 run scoreboard players get #days vl
execute if score #days vl matches 1.. run function village_life:ui/part/work_ready with storage village_life:arg
execute if score #days vl matches 0 if score #level vl matches 1 run data modify storage village_life:view d.body append value {"type":"minecraft:plain_message","contents":[{"object":"atlas","sprite":"item/clock_00"},{"text":" Work piles up each day, up to 2 days. Come back tomorrow.","color":"gray"}],"width":300}
execute if score #days vl matches 0 if score #level vl matches 2 run data modify storage village_life:view d.body append value {"type":"minecraft:plain_message","contents":[{"object":"atlas","sprite":"item/clock_00"},{"text":" Work piles up each day, up to 4 days. Come back tomorrow.","color":"gray"}],"width":300}
execute if score #days vl matches 0 if score #level vl matches 3 run data modify storage village_life:view d.body append value {"type":"minecraft:plain_message","contents":[{"object":"atlas","sprite":"item/clock_00"},{"text":" Work piles up each day, up to 5 days. Come back tomorrow.","color":"gray"}],"width":300}
execute if score #days vl matches 0 if score #level vl matches 4 run data modify storage village_life:view d.body append value {"type":"minecraft:plain_message","contents":[{"object":"atlas","sprite":"item/clock_00"},{"text":" Work piles up each day, up to 7 days. Come back tomorrow.","color":"gray"}],"width":300}
execute if score #days vl matches 0 if score #level vl matches 5 run data modify storage village_life:view d.body append value {"type":"minecraft:plain_message","contents":[{"object":"atlas","sprite":"item/clock_00"},{"text":" Work piles up each day, up to 10 days. Come back tomorrow.","color":"gray"}],"width":300}
execute if score #days vl matches 0 if score #level vl matches 6 run data modify storage village_life:view d.body append value {"type":"minecraft:plain_message","contents":[{"object":"atlas","sprite":"item/clock_00"},{"text":" Work piles up each day, up to 14 days. Come back tomorrow.","color":"gray"}],"width":300}
execute store result storage village_life:arg used int 1 run scoreboard players get #used vl
execute store result storage village_life:arg cap int 1 run scoreboard players get #cap vl
execute if score #store vl matches 1 run function village_life:ui/part/store with storage village_life:arg
execute if score #store vl matches 0 run data modify storage village_life:view d.body append value {"type":"minecraft:plain_message","contents":[{"object":"atlas","sprite":"block/oak_planks"},{"text":" No storehouse: put a chest or barrel within 3 blocks of the bell, and collected work goes into it.","color":"gray"}],"width":300}
execute store result storage village_life:arg have int 1 run scoreboard players get #have vl
execute if score #req vl matches 1 run function village_life:panel/request_1
execute if score #req vl matches 2 run function village_life:panel/request_2
execute if score #req vl matches 3 run function village_life:panel/request_3
execute if score #req vl matches 4 run function village_life:panel/request_4
execute if score #req vl matches 5 run function village_life:panel/request_5
execute if score #req vl matches 6 run function village_life:panel/request_6
execute if score #req vl matches 7 run function village_life:panel/request_7
execute if score #req vl matches 8 run function village_life:panel/request_8
execute if score #req vl matches 9 run function village_life:panel/request_9
execute if score #req vl matches 10 run function village_life:panel/request_10
execute if score #req vl matches 11 run function village_life:panel/request_11
execute if score #req vl matches 12 run function village_life:panel/request_12
execute if score #req vl matches 13 run function village_life:panel/request_13
execute if score #req vl matches 14 run function village_life:panel/request_14
execute if score #req vl matches 15 run function village_life:panel/request_15
execute if score #req vl matches 16 run function village_life:panel/request_16
execute if score #req vl matches 17 run function village_life:panel/request_17
execute if score #req vl matches 18 run function village_life:panel/request_18
execute if score #req vl matches 0 run data modify storage village_life:view d.body append value {"type":"minecraft:plain_message","contents":[{"object":"atlas","sprite":"item/emerald"},{"text":" No request right now. The village asks for help now and then.","color":"gray"}],"width":300}
execute if score #days vl matches 1.. if score #store vl matches 1 run function village_life:ui/part/collect_store with storage village_life:arg
execute if score #days vl matches 1.. if score #store vl matches 0 run function village_life:ui/part/collect with storage village_life:arg
execute if score #days vl matches 0 run data modify storage village_life:view d.actions append value {"label":{"text":"Nothing to collect yet","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
execute if score #req vl matches 1 if score #have vl matches 16.. run data modify storage village_life:view d.actions append value {"label":{"text":"Deliver 16 Bread","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 2"},"tooltip":{"text":"Uses the sack first, then inventory. Reward: 6 emeralds and XP.","color":"gray"}}
execute if score #req vl matches 2 if score #have vl matches 32.. run data modify storage village_life:view d.actions append value {"label":{"text":"Deliver 32 Torches","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 2"},"tooltip":{"text":"Uses the sack first, then inventory. Reward: 4 emeralds and XP.","color":"gray"}}
execute if score #req vl matches 3 if score #have vl matches 2.. run data modify storage village_life:view d.actions append value {"label":{"text":"Deliver 2 Beds","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 2"},"tooltip":{"text":"Uses the sack first, then inventory. Reward: 6 emeralds and XP.","color":"gray"}}
execute if score #req vl matches 4 if score #have vl matches 8.. run data modify storage village_life:view d.actions append value {"label":{"text":"Deliver 8 Iron Ingots","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 2"},"tooltip":{"text":"Uses the sack first, then inventory. Reward: 8 emeralds and XP.","color":"gray"}}
execute if score #req vl matches 5 if score #have vl matches 32.. run data modify storage village_life:view d.actions append value {"label":{"text":"Deliver 32 Logs","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 2"},"tooltip":{"text":"Uses the sack first, then inventory. Reward: 6 emeralds and XP.","color":"gray"}}
execute if score #req vl matches 6 if score #have vl matches 8.. run data modify storage village_life:view d.actions append value {"label":{"text":"Deliver 8 Cooked Cod","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 2"},"tooltip":{"text":"Uses the sack first, then inventory. Reward: 4 emeralds and XP.","color":"gray"}}
execute if score #req vl matches 7 if score #have vl matches 8.. run data modify storage village_life:view d.actions append value {"label":{"text":"Deliver 8 Flowers","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 2"},"tooltip":{"text":"Uses the sack first, then inventory. Reward: 4 emeralds and XP.","color":"gray"}}
execute if score #req vl matches 8 if score #have vl matches 4.. run data modify storage village_life:view d.actions append value {"label":{"text":"Deliver 4 Lanterns","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 2"},"tooltip":{"text":"Uses the sack first, then inventory. Reward: 6 emeralds and XP.","color":"gray"}}
execute if score #req vl matches 9 if score #have vl matches 6.. run data modify storage village_life:view d.actions append value {"label":{"text":"Deliver 6 Hay Bales","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 2"},"tooltip":{"text":"Uses the sack first, then inventory. Reward: 5 emeralds and XP.","color":"gray"}}
execute if score #req vl matches 10 if score #have vl matches 16.. run data modify storage village_life:view d.actions append value {"label":{"text":"Deliver 16 Glass Panes","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 2"},"tooltip":{"text":"Uses the sack first, then inventory. Reward: 5 emeralds and XP.","color":"gray"}}
execute if score #req vl matches 11 if score #have vl matches 3.. run data modify storage village_life:view d.actions append value {"label":{"text":"Deliver 3 Books","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 2"},"tooltip":{"text":"Uses the sack first, then inventory. Reward: 6 emeralds and XP.","color":"gray"}}
execute if score #req vl matches 12 if score #have vl matches 1.. run data modify storage village_life:view d.actions append value {"label":{"text":"Deliver A Cake","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 2"},"tooltip":{"text":"Uses the sack first, then inventory. Reward: 8 emeralds and XP.","color":"gray"}}
execute if score #req vl matches 13 if score #have vl matches 16.. run data modify storage village_life:view d.actions append value {"label":{"text":"Deliver 16 Copper Ingots","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 2"},"tooltip":{"text":"Uses the sack first, then inventory. Reward: 6 emeralds and XP.","color":"gray"}}
execute if score #req vl matches 14 if score #have vl matches 32.. run data modify storage village_life:view d.actions append value {"label":{"text":"Deliver 32 Sand","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 2"},"tooltip":{"text":"Uses the sack first, then inventory. Reward: 5 emeralds and XP.","color":"gray"}}
execute if score #req vl matches 15 if score #have vl matches 16.. run data modify storage village_life:view d.actions append value {"label":{"text":"Deliver 16 Moss Blocks","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 2"},"tooltip":{"text":"Uses the sack first, then inventory. Reward: 6 emeralds and XP.","color":"gray"}}
execute if score #req vl matches 16 if score #have vl matches 24.. run data modify storage village_life:view d.actions append value {"label":{"text":"Deliver 24 Clay Balls","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 2"},"tooltip":{"text":"Uses the sack first, then inventory. Reward: 6 emeralds and XP.","color":"gray"}}
execute if score #req vl matches 17 if score #have vl matches 32.. run data modify storage village_life:view d.actions append value {"label":{"text":"Deliver 32 Bamboo","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 2"},"tooltip":{"text":"Uses the sack first, then inventory. Reward: 5 emeralds and XP.","color":"gray"}}
execute if score #req vl matches 18 if score #have vl matches 16.. run data modify storage village_life:view d.actions append value {"label":{"text":"Deliver 16 Cactus","color":"green"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 2"},"tooltip":{"text":"Uses the sack first, then inventory. Reward: 6 emeralds and XP.","color":"gray"}}
execute if score #req vl matches 1 if score #have vl matches ..15 run data modify storage village_life:view d.actions append value {"label":{"text":"Bring 16 Bread","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
execute if score #req vl matches 2 if score #have vl matches ..31 run data modify storage village_life:view d.actions append value {"label":{"text":"Bring 32 Torches","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
execute if score #req vl matches 3 if score #have vl matches ..1 run data modify storage village_life:view d.actions append value {"label":{"text":"Bring 2 Beds","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
execute if score #req vl matches 4 if score #have vl matches ..7 run data modify storage village_life:view d.actions append value {"label":{"text":"Bring 8 Iron Ingots","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
execute if score #req vl matches 5 if score #have vl matches ..31 run data modify storage village_life:view d.actions append value {"label":{"text":"Bring 32 Logs","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
execute if score #req vl matches 6 if score #have vl matches ..7 run data modify storage village_life:view d.actions append value {"label":{"text":"Bring 8 Cooked Cod","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
execute if score #req vl matches 7 if score #have vl matches ..7 run data modify storage village_life:view d.actions append value {"label":{"text":"Bring 8 Flowers","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
execute if score #req vl matches 8 if score #have vl matches ..3 run data modify storage village_life:view d.actions append value {"label":{"text":"Bring 4 Lanterns","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
execute if score #req vl matches 9 if score #have vl matches ..5 run data modify storage village_life:view d.actions append value {"label":{"text":"Bring 6 Hay Bales","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
execute if score #req vl matches 10 if score #have vl matches ..15 run data modify storage village_life:view d.actions append value {"label":{"text":"Bring 16 Glass Panes","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
execute if score #req vl matches 11 if score #have vl matches ..2 run data modify storage village_life:view d.actions append value {"label":{"text":"Bring 3 Books","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
execute if score #req vl matches 12 if score #have vl matches ..0 run data modify storage village_life:view d.actions append value {"label":{"text":"Bring A Cake","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
execute if score #req vl matches 13 if score #have vl matches ..15 run data modify storage village_life:view d.actions append value {"label":{"text":"Bring 16 Copper Ingots","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
execute if score #req vl matches 14 if score #have vl matches ..31 run data modify storage village_life:view d.actions append value {"label":{"text":"Bring 32 Sand","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
execute if score #req vl matches 15 if score #have vl matches ..15 run data modify storage village_life:view d.actions append value {"label":{"text":"Bring 16 Moss Blocks","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
execute if score #req vl matches 16 if score #have vl matches ..23 run data modify storage village_life:view d.actions append value {"label":{"text":"Bring 24 Clay Balls","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
execute if score #req vl matches 17 if score #have vl matches ..31 run data modify storage village_life:view d.actions append value {"label":{"text":"Bring 32 Bamboo","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
execute if score #req vl matches 18 if score #have vl matches ..15 run data modify storage village_life:view d.actions append value {"label":{"text":"Bring 16 Cactus","color":"dark_gray"},"width":150,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
data modify storage village_life:view d.actions append value {"label":{"text":"Buildings","color":"aqua"},"width":140,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 10"},"tooltip":{"text":"Self-building village structures (preview + confirm).","color":"gray"}}
data modify storage village_life:view d.actions append value {"label":{"text":"Trade Board","color":"yellow"},"width":140,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 11"},"tooltip":{"text":"Rotating extra barter contracts.","color":"gray"}}
data modify storage village_life:view d.actions append value {"label":{"text":"Show border","color":"light_purple"},"width":140,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 15"},"tooltip":{"text":"Marks the village's edge for 30 seconds.","color":"gray"}}
data modify storage village_life:view d.actions append value {"label":{"text":"Close","color":"gray"},"width":100,"action":{"type":"minecraft:run_command","command":"/trigger vl.act set 9"}}
function village_life:ui/show with storage village_life:view
