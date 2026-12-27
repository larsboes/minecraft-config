execute if score @s sq.knife matches 1.. run return 0
scoreboard players set @s sq.knife 1
function skyblock:quests/had/knife
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Sharp ideas","color":"yellow"},{"text":". Reward: 30 XP, 2 coins, 4 × Apple. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests knife"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
