execute if score @s sq.dirt matches 1.. run return 0
scoreboard players set @s sq.dirt 1
function skyblock:quests/had/dirt
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"More ground","color":"yellow"},{"text":". Reward: 20 XP, 1 coin, 8 × Bone Meal. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests dirt"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
