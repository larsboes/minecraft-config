execute if score @s sq.travel matches 1.. run return 0
scoreboard players set @s sq.travel 1
function skyblock:quests/had/travel
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Fast travel","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 16 × Bread. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests travel"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
