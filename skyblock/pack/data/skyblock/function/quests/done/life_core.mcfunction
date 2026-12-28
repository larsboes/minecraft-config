execute if score @s sq.life_core matches 1.. run return 0
scoreboard players set @s sq.life_core 1
function skyblock:quests/had/life_core
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Core of Life","color":"yellow"},{"text":". Reward: 300 XP, 15 coins, 16 × Bottle o' Enchanting or 4 × Ghast Tear or 4 × Golden Apple. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests life_core"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
