execute if score @s sq.board matches 1.. run return 0
scoreboard players set @s sq.board 1
function skyblock:quests/had/board
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Chop chop","color":"yellow"},{"text":". Reward: 30 XP, 2 coins, 4 × Raw Beef. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests board"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
