execute if score @s sq.end_stone matches 1.. run return 0
scoreboard players set @s sq.end_stone 1
function skyblock:quests/had/end_stone
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Pale garden","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 8 × End Rod. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests end_stone"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
