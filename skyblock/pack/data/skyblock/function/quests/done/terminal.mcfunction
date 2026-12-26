execute if score @s sq.terminal matches 1.. run return 0
scoreboard players set @s sq.terminal 1
function skyblock:quests/had/terminal
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"One screen for all chests","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 16 × Inventory Cable or 16 × Chest or 32 × Copper Ingot. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests terminal"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
