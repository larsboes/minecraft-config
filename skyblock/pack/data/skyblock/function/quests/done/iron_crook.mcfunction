execute if score @s sq.iron_crook matches 1.. run return 0
scoreboard players set @s sq.iron_crook 1
function skyblock:quests/had/iron_crook
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"A better crook","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 32 × Bone Meal. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests iron_crook"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
