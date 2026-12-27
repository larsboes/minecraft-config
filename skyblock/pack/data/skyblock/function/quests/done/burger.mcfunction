execute if score @s sq.burger matches 1.. run return 0
scoreboard players set @s sq.burger 1
function skyblock:quests/had/burger
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Worth the work","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 4 × Hamburger. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests burger"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
