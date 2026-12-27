execute if score @s sq.soil matches 1.. run return 0
scoreboard players set @s sq.soil 1
function skyblock:quests/had/soil
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Good dirt","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 4 × Bone Block. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests soil"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
