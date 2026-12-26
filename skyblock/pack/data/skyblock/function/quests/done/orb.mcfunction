execute if score @s sq.orb matches 1.. run return 0
scoreboard players set @s sq.orb 1
function skyblock:quests/had/orb
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Lightning in a ball","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 16 × Gold Ingot. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests orb"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
