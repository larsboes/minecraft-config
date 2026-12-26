execute if score @s sq.crusher matches 1.. run return 0
scoreboard players set @s sq.crusher 1
function skyblock:quests/had/crusher
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Ground down","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 16 × Iron Ingot. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests crusher"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
