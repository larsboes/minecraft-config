execute if score @s sq.power matches 1.. run return 0
scoreboard players set @s sq.power 1
function skyblock:quests/had/power
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"First power","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 8 × Bone Block. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests power"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
