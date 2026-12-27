execute if score @s sq.fabricator matches 1.. run return 0
scoreboard players set @s sq.fabricator 1
function skyblock:quests/had/fabricator
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Made to order","color":"yellow"},{"text":". Reward: 200 XP, 10 coins, 8 × Diamond or 16 × Ender Pearl or 32 × Gold Ingot. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests fabricator"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
