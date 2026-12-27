execute if score @s sq.cables matches 1.. run return 0
scoreboard players set @s sq.cables 1
function skyblock:quests/had/cables
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Cables to every chest","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 8 × Chest. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests cables"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
