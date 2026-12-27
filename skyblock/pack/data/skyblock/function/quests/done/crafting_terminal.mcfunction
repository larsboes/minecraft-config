execute if score @s sq.crafting_terminal matches 1.. run return 0
scoreboard players set @s sq.crafting_terminal 1
function skyblock:quests/had/crafting_terminal
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Craft from every chest","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 8 × Chest. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests crafting_terminal"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
