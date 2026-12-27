execute if score @s sq.simulation matches 1.. run return 0
scoreboard players set @s sq.simulation 1
function skyblock:quests/had/simulation
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Only a simulation","color":"yellow"},{"text":". Reward: 150 XP, 8 coins, 32 × Prediction Matrix. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests simulation"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
