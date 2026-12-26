function skyblock:quests/sync
function skyblock:quests/find
data modify storage skyblock:quests d set value {"type":"minecraft:multi_action","title":{"text":"Autocrafting","color":"gold"},"columns":1,"pause":false,"body":[],"actions":[]}
function skyblock:quests/page/autocraft
execute unless score #goal sq.calc matches 27 unless score @s sq.autocraft matches 1.. run data modify storage skyblock:quests d.actions append value {"label":{"text":"Make this my goal","color":"green"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests g_autocraft"}}
data modify storage skyblock:quests d.actions append value {"label":{"text":"‹ The network","color":"aqua"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests c_network"}}
data modify storage skyblock:quests d.actions append value {"label":{"text":"‹ Quest Book","color":"aqua"},"width":300,"action":{"type":"minecraft:run_command","command":"/quests main"}}
function skyblock:quests/show with storage skyblock:quests
