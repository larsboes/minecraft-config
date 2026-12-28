execute if score @s sq.earth_core matches 1.. run return 0
scoreboard players set @s sq.earth_core 1
function skyblock:quests/had/earth_core
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Core of Earth","color":"yellow"},{"text":". Reward: 300 XP, 15 coins, 16 × Bottle o' Enchanting or 8 × Diamond or 4 × Golden Apple. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests earth_core"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
