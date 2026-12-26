function skyblock:quests/sync
function skyblock:quests/find
data modify storage skyblock:quests d set value {"type":"minecraft:multi_action","title":{"text":"Stone from leaves","color":"gold"},"columns":1,"pause":false,"body":[],"actions":[]}
function skyblock:quests/page/stone
execute unless score #goal sq.calc matches 3 unless score @s sq.stone matches 1.. run data modify storage skyblock:quests d.actions append value {"label":{"text":"Make this my goal","color":"green"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests g_stone"}}
data modify storage skyblock:quests d.actions append value {"label":{"text":"‹ First steps","color":"aqua"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests c_start"}}
data modify storage skyblock:quests d.actions append value {"label":{"text":"‹ Quest Book","color":"aqua"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests main"}}
function skyblock:quests/show with storage skyblock:quests
