execute if score @s sq.gas_power matches 1.. run return 0
scoreboard players set @s sq.gas_power 1
function skyblock:quests/had/gas_power
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Gas power","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 64 × Bio Fuel. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests gas_power"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
