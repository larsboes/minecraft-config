execute if score @s sq.wind matches 1.. run return 0
scoreboard players set @s sq.wind 1
function skyblock:quests/had/wind
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Power from the wind","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 8 × Alloy Infused. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests wind"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
