execute if score @s sq.carry matches 1.. run return 0
scoreboard players set @s sq.carry 1
function skyblock:quests/had/carry
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Heavy lifting","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 8 × Chest. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests carry"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
