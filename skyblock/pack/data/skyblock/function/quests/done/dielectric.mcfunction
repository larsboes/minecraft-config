execute if score @s sq.dielectric matches 1.. run return 0
scoreboard players set @s sq.dielectric 1
function skyblock:quests/had/dielectric
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Black paste","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 16 × Dielectric Paste. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests dielectric"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
