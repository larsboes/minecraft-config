execute if score @s sq.auto_hammer matches 1.. run return 0
scoreboard players set @s sq.auto_hammer 1
function skyblock:quests/had/auto_hammer
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Hands off","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 64 × Cobblestone. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests auto_hammer"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
