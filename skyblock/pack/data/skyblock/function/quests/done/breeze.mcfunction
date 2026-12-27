execute if score @s sq.breeze matches 1.. run return 0
scoreboard players set @s sq.breeze 1
function skyblock:quests/had/breeze
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Fresh wind","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 16 × Wind Charge. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests breeze"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
