execute if score @s sq.niotic matches 1.. run return 0
scoreboard players set @s sq.niotic 1
function skyblock:quests/had/niotic
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Charged diamonds","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 4 × Diamond. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests niotic"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
