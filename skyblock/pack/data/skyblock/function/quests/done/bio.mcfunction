execute if score @s sq.bio matches 1.. run return 0
scoreboard players set @s sq.bio 1
function skyblock:quests/had/bio
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Green power","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 32 × Bio Fuel. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests bio"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
