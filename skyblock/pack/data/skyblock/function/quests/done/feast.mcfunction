execute if score @s sq.feast matches 1.. run return 0
scoreboard players set @s sq.feast 1
function skyblock:quests/had/feast
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Dinner for four","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 2 × Golden Apple or 32 × Golden Carrot or 4 × Cake. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests feast"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
