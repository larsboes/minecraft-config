execute if score @s sq.purify matches 1.. run return 0
scoreboard players set @s sq.purify 1
function skyblock:quests/had/purify
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Twice the metal","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 32 × Raw Gold. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests purify"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
