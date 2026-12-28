execute if score @s sq.nether matches 1.. run return 0
scoreboard players set @s sq.nether 1
function skyblock:quests/had/nether
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Into the Nether","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 2 × Golden Apple or 16 × Obsidian or 32 × Nether Quartz. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests nether"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
