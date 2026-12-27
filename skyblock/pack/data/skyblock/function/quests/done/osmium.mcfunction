execute if score @s sq.osmium matches 1.. run return 0
scoreboard players set @s sq.osmium 1
function skyblock:quests/had/osmium
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Osmium orchard","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 8 × Iron Ingot. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests osmium"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
