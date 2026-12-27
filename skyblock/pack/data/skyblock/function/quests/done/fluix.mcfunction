execute if score @s sq.fluix matches 1.. run return 0
scoreboard players set @s sq.fluix 1
function skyblock:quests/had/fluix
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Purple harvest","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 8 × Fluix Crystal. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests fluix"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
