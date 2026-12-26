function skyblock:quests/sync
function skyblock:quests/find
data modify storage skyblock:quests d set value {"type":"minecraft:multi_action","title":{"text":"A door in the void","color":"gold"},"columns":1,"pause":false,"body":[],"actions":[]}
function skyblock:quests/page/end_gate
execute unless score #goal sq.calc matches 31 unless score @s sq.end_gate matches 1.. run data modify storage skyblock:quests d.actions append value {"label":{"text":"Make this my goal","color":"green"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests g_end_gate"}}
data modify storage skyblock:quests d.actions append value {"label":{"text":"‹ Beyond the void","color":"aqua"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests c_beyond"}}
data modify storage skyblock:quests d.actions append value {"label":{"text":"‹ Quest Book","color":"aqua"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests main"}}
function skyblock:quests/show with storage skyblock:quests
