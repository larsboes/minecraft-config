execute if score @s sq.leather matches 1.. run return 0
scoreboard players set @s sq.leather 1
function skyblock:quests/had/leather
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"No cows harmed","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 8 × Golden Carrot. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests leather"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
