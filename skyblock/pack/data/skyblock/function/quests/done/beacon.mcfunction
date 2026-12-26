execute if score @s sq.beacon matches 1.. run return 0
scoreboard players set @s sq.beacon 1
function skyblock:quests/had/beacon
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Light of the sky","color":"yellow"},{"text":". Reward: 300 XP, 15 coins, 16 × Diamond. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests beacon"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
