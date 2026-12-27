execute if score @s sq.wireless matches 1.. run return 0
scoreboard players set @s sq.wireless 1
function skyblock:quests/had/wireless
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Storage from afar","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 8 × Glowstone. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests wireless"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
