execute if score @s sq.model matches 1.. run return 0
scoreboard players set @s sq.model 1
function skyblock:quests/had/model
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Know your enemy","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 8 × Gold Ingot. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests model"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
