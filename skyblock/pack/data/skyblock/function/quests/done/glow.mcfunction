execute if score @s sq.glow matches 1.. run return 0
scoreboard players set @s sq.glow 1
function skyblock:quests/had/glow
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Light on a branch","color":"yellow"},{"text":". Reward: 100 XP, 5 coins, 8 × Glowstone. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests glow"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
