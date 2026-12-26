execute if score @s sq.crook matches 1.. run return 0
scoreboard players set @s sq.crook 1
function skyblock:quests/had/crook
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"By hook or by crook","color":"yellow"},{"text":". Reward: 20 XP, 1 coin, 16 × Bone Meal. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests crook"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
