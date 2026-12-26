execute if score @s sq.backpack matches 1.. run return 0
scoreboard players set @s sq.backpack 1
function skyblock:quests/had/backpack
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Room to carry","color":"yellow"},{"text":". Reward: 20 XP, 1 coin, 8 × Cooked Beef. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests backpack"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
