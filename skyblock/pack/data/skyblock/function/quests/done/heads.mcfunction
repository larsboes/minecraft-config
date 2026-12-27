execute if score @s sq.heads matches 1.. run return 0
scoreboard players set @s sq.heads 1
function skyblock:quests/had/heads
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Head hunter","color":"yellow"},{"text":". Reward: 200 XP, 10 coins, 16 × Tnt. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests heads"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
