execute if score @s sq.feather matches 1.. run return 0
scoreboard players set @s sq.feather 1
function skyblock:quests/had/feather
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Birds of a branch","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 16 × Arrow. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests feather"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
