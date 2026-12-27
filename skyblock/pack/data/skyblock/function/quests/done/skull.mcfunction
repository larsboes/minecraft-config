execute if score @s sq.skull matches 1.. run return 0
scoreboard players set @s sq.skull 1
function skyblock:quests/had/skull
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Bad harvest","color":"yellow"},{"text":". Reward: 150 XP, 8 coins, 4 × Golden Apple. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests skull"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
