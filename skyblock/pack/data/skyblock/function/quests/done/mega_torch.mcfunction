execute if score @s sq.mega_torch matches 1.. run return 0
scoreboard players set @s sq.mega_torch 1
function skyblock:quests/had/mega_torch
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"No more visitors","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 64 × Torch. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests mega_torch"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
