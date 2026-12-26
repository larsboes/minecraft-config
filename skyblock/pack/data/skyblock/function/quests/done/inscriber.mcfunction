execute if score @s sq.inscriber matches 1.. run return 0
scoreboard players set @s sq.inscriber 1
function skyblock:quests/had/inscriber
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Processors","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 8 × Gold Ingot. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests inscriber"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
