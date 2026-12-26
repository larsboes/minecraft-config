execute if score @s sq.end matches 1.. run return 0
scoreboard players set @s sq.end 1
function skyblock:quests/had/end
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"The End","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 8 × Diamond or 16 × Ender Pearl or 2 × Shulker Shell. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests end"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
