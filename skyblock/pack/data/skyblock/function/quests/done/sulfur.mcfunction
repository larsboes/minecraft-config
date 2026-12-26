execute if score @s sq.sulfur matches 1.. run return 0
scoreboard players set @s sq.sulfur 1
function skyblock:quests/had/sulfur
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"A strange smell","color":"yellow"},{"text":". Reward: 100 XP, 5 coins, 16 × Gunpowder. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests sulfur"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
