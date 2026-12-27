execute if score @s sq.solar matches 1.. run return 0
scoreboard players set @s sq.solar 1
function skyblock:quests/had/solar
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Free energy","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 32 × Lapis Lazuli. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests solar"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
