execute if score @s sq.rice matches 1.. run return 0
scoreboard players set @s sq.rice 1
function skyblock:quests/had/rice
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Warm meals","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 4 × Tomato Sauce. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests rice"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
