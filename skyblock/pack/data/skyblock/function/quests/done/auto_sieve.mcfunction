execute if score @s sq.auto_sieve matches 1.. run return 0
scoreboard players set @s sq.auto_sieve 1
function skyblock:quests/had/auto_sieve
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Rubble in, ore out","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 4 × Hopper or 32 × Redstone Dust or 64 × Bone Meal. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests auto_sieve"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
