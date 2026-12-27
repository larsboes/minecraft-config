execute if score @s sq.elevator matches 1.. run return 0
scoreboard players set @s sq.elevator 1
function skyblock:quests/had/elevator
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Going up","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 2 × Elevator White. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests elevator"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
