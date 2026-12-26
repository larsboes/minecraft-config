execute if score @s sq.stone matches 1.. run return 0
scoreboard players set @s sq.stone 1
function skyblock:quests/had/stone
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Stone from leaves","color":"yellow"},{"text":". Reward: 20 XP, 1 coin, 8 × Bread. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests stone"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
