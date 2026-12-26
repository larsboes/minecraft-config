function skyblock:quests/sync
function skyblock:quests/find
data modify storage skyblock:quests d set value {"type":"minecraft:multi_action","title":{"text":"Rubble in, ore out","color":"gold"},"columns":1,"pause":false,"body":[],"actions":[]}
function skyblock:quests/page/auto_sieve
execute unless score #goal sq.calc matches 17 unless score @s sq.auto_sieve matches 1.. run data modify storage skyblock:quests d.actions append value {"label":{"text":"Make this my goal","color":"green"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests g_auto_sieve"}}
data modify storage skyblock:quests d.actions append value {"label":{"text":"‹ Machines","color":"aqua"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests c_machines"}}
data modify storage skyblock:quests d.actions append value {"label":{"text":"‹ Quest Book","color":"aqua"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests main"}}
function skyblock:quests/show with storage skyblock:quests
