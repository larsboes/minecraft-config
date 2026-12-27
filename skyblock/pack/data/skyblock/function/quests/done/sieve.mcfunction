execute if score @s sq.sieve matches 1.. run return 0
scoreboard players set @s sq.sieve 1
function skyblock:quests/had/sieve
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Sift the rubble","color":"yellow"},{"text":". Reward: 20 XP, 1 coin, 32 × Gravel. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests sieve"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
