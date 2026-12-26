function skyblock:quests/sync
function skyblock:quests/find
data modify storage skyblock:quests d set value {"type":"minecraft:multi_action","title":{"text":"Metal fruit","color":"gold"},"columns":1,"pause":false,"body":[],"actions":[]}
function skyblock:quests/page/iron
execute unless score #goal sq.calc matches 6 unless score @s sq.iron matches 1.. run data modify storage skyblock:quests d.actions append value {"label":{"text":"Make this my goal","color":"green"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests g_iron"}}
data modify storage skyblock:quests d.actions append value {"label":{"text":"‹ First steps","color":"aqua"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests c_start"}}
data modify storage skyblock:quests d.actions append value {"label":{"text":"‹ Quest Book","color":"aqua"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests main"}}
function skyblock:quests/show with storage skyblock:quests
