execute if score @s sq.iron matches 1.. run return 0
scoreboard players set @s sq.iron 1
function skyblock:quests/had/iron
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Metal fruit","color":"yellow"},{"text":". Reward: 20 XP, 1 coin, 16 × Torch. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests iron"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
