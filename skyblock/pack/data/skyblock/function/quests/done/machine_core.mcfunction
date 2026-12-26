execute if score @s sq.machine_core matches 1.. run return 0
scoreboard players set @s sq.machine_core 1
function skyblock:quests/had/machine_core
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Core of Machines","color":"yellow"},{"text":". Reward: 300 XP, 15 coins, 16 × Experience Bottle. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests machine_core"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
