execute if score @s sq.sunlight matches 1.. run return 0
scoreboard players set @s sq.sunlight 1
function skyblock:quests/had/sunlight
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Power from the sun","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 32 × Glass. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests sunlight"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
