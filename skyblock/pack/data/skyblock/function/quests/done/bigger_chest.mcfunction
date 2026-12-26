execute if score @s sq.bigger_chest matches 1.. run return 0
scoreboard players set @s sq.bigger_chest 1
function skyblock:quests/had/bigger_chest
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Bigger chests","color":"yellow"},{"text":". Reward: 50 XP, 3 coins, 16 × Copper Ingot. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests bigger_chest"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
