execute if score @s sq.stack_upgrade matches 1.. run return 0
scoreboard players set @s sq.stack_upgrade 1
function skyblock:quests/had/stack_upgrade
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Deep pockets","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 16 × Copper Ingot. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests stack_upgrade"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
