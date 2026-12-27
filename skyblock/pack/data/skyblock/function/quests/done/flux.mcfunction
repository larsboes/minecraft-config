execute if score @s sq.flux matches 1.. run return 0
scoreboard players set @s sq.flux 1
function skyblock:quests/had/flux
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Power without cables","color":"yellow"},{"text":". Reward: 150 XP, 8 coins, 4 × Flux Core or 16 × Ender Pearl or 32 × Obsidian. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests flux"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
