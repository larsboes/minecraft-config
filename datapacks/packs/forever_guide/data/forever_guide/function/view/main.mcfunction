data modify storage forever_guide:view d set value {"type":"minecraft:multi_action","title":["",{"object":"atlas","sprite":"item/written_book"},{"text":" Quest Book","color":"gold"}],"columns":1,"pause":false,"can_close_with_escape":true,"body":[],"actions":[]}
function forever_guide:count/all
execute store result storage forever_guide:arg done int 1 run scoreboard players get #done quests.calc
execute store result storage forever_guide:arg ready int 1 run scoreboard players get #ready quests.calc
function forever_guide:part/progress with storage forever_guide:arg
function forever_guide:view/next
execute if score #ready quests.calc matches 1.. run function forever_guide:part/claim_all with storage forever_guide:arg
function forever_guide:count/start
execute store result storage forever_guide:arg n int 1 run scoreboard players get #cdone quests.calc
data modify storage forever_guide:arg mark set value " "
execute if score #cready quests.calc matches 1.. run data modify storage forever_guide:arg mark set value "  Reward waiting!"
execute if score #cready quests.calc matches 0 if score #cdone quests.calc matches 4 run data modify storage forever_guide:arg mark set value "  ✔"
function forever_guide:part/chapter/start with storage forever_guide:arg
function forever_guide:count/village
execute store result storage forever_guide:arg n int 1 run scoreboard players get #cdone quests.calc
data modify storage forever_guide:arg mark set value " "
execute if score #cready quests.calc matches 1.. run data modify storage forever_guide:arg mark set value "  Reward waiting!"
execute if score #cready quests.calc matches 0 if score #cdone quests.calc matches 4 run data modify storage forever_guide:arg mark set value "  ✔"
function forever_guide:part/chapter/village with storage forever_guide:arg
function forever_guide:count/milestones
execute store result storage forever_guide:arg n int 1 run scoreboard players get #cdone quests.calc
data modify storage forever_guide:arg mark set value " "
execute if score #cready quests.calc matches 1.. run data modify storage forever_guide:arg mark set value "  Reward waiting!"
execute if score #cready quests.calc matches 0 if score #cdone quests.calc matches 5 run data modify storage forever_guide:arg mark set value "  ✔"
function forever_guide:part/chapter/milestones with storage forever_guide:arg
function forever_guide:count/kitchen
execute store result storage forever_guide:arg n int 1 run scoreboard players get #cdone quests.calc
data modify storage forever_guide:arg mark set value " "
execute if score #cready quests.calc matches 1.. run data modify storage forever_guide:arg mark set value "  Reward waiting!"
execute if score #cready quests.calc matches 0 if score #cdone quests.calc matches 2 run data modify storage forever_guide:arg mark set value "  ✔"
function forever_guide:part/chapter/kitchen with storage forever_guide:arg
function forever_guide:count/explorer
execute store result storage forever_guide:arg n int 1 run scoreboard players get #cdone quests.calc
data modify storage forever_guide:arg mark set value " "
execute if score #cready quests.calc matches 1.. run data modify storage forever_guide:arg mark set value "  Reward waiting!"
execute if score #cready quests.calc matches 0 if score #cdone quests.calc matches 3 run data modify storage forever_guide:arg mark set value "  ✔"
function forever_guide:part/chapter/explorer with storage forever_guide:arg
function forever_guide:view/show with storage forever_guide:view
