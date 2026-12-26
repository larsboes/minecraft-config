function skyblock:quests/sync
function skyblock:quests/find
data modify storage skyblock:quests d set value {"type":"minecraft:multi_action","title":{"text":"It moves","color":"gold"},"columns":1,"pause":false,"body":[],"actions":[]}
function skyblock:quests/page/living_soil
execute unless score #goal sq.calc matches 30 unless score @s sq.living_soil matches 1.. run data modify storage skyblock:quests d.actions append value {"label":{"text":"Make this my goal","color":"green"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests g_living_soil"}}
data modify storage skyblock:quests d.actions append value {"label":{"text":"‹ Beyond the void","color":"aqua"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests c_beyond"}}
data modify storage skyblock:quests d.actions append value {"label":{"text":"‹ Quest Book","color":"aqua"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests main"}}
function skyblock:quests/show with storage skyblock:quests
