execute if score @s sq.iron_backpack matches 1.. run return 0
scoreboard players set @s sq.iron_backpack 1
function skyblock:quests/had/iron_backpack
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"A bigger bag","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 8 × Golden Carrot. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests iron_backpack"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
