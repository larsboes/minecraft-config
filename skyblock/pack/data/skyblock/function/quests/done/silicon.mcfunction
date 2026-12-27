execute if score @s sq.silicon matches 1.. run return 0
scoreboard players set @s sq.silicon 1
function skyblock:quests/had/silicon
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Chips from a tree","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 16 × Silicon. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests silicon"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
