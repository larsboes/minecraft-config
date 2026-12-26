execute if score @s sq.crops matches 1.. run return 0
scoreboard players set @s sq.crops 1
function skyblock:quests/had/crops
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Strange seeds","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 16 × Bone Meal. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests crops"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
