execute if score @s sq.steel matches 1.. run return 0
scoreboard players set @s sq.steel 1
function skyblock:quests/had/steel
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Steel","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 32 × Coal. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests steel"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
