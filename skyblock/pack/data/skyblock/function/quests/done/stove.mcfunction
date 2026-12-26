execute if score @s sq.stove matches 1.. run return 0
scoreboard players set @s sq.stove 1
function skyblock:quests/had/stove
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"The heart of the kitchen","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 16 × Coal. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests stove"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
