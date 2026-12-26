execute if score @s sq.uraninite matches 1.. run return 0
scoreboard players set @s sq.uraninite 1
function skyblock:quests/had/uraninite
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Glowing fruit","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 8 × Uraninite. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests uraninite"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
