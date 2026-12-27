execute if score @s sq.islands matches 1.. run return 0
scoreboard players set @s sq.islands 1
function skyblock:quests/had/islands
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Around the world","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 4 × Name Tag or 2 × Saddle or 2 × Bee Spawn Egg. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests islands"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
