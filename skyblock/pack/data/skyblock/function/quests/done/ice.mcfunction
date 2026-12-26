execute if score @s sq.ice matches 1.. run return 0
scoreboard players set @s sq.ice 1
function skyblock:quests/had/ice
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Cold feet","color":"yellow"},{"text":". Reward: 100 XP, 5 coins, 16 × Snow Block. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests ice"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
