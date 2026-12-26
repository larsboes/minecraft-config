execute if score @s sq.brew matches 1.. run return 0
scoreboard players set @s sq.brew 1
function skyblock:quests/had/brew
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Bubbling","color":"yellow"},{"text":". Reward: 150 XP, 8 coins, 4 × Glistering Melon Slice. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests brew"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
