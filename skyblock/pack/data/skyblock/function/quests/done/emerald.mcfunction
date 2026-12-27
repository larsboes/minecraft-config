execute if score @s sq.emerald matches 1.. run return 0
scoreboard players set @s sq.emerald 1
function skyblock:quests/had/emerald
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Green with envy","color":"yellow"},{"text":". Reward: 100 XP, 5 coins, 16 × Golden Carrot. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests emerald"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
