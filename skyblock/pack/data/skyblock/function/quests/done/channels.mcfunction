execute if score @s sq.channels matches 1.. run return 0
scoreboard players set @s sq.channels 1
function skyblock:quests/had/channels
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Room for more devices","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 16 × Fluix ME Glass Cable. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests channels"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
