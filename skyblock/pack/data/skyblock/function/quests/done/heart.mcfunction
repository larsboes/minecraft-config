execute if score @s sq.heart matches 1.. run return 0
scoreboard players set @s sq.heart 1
function skyblock:quests/had/heart
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Heart of the Sky","color":"yellow"},{"text":". Reward: 300 XP, 15 coins, 4 × Enchanted Golden Apple, 64 × Firework Rocket. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests heart"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
