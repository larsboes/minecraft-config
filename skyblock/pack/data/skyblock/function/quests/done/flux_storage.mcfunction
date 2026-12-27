execute if score @s sq.flux_storage matches 1.. run return 0
scoreboard players set @s sq.flux_storage 1
function skyblock:quests/had/flux_storage
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"A lake of power","color":"yellow"},{"text":". Reward: 150 XP, 8 coins, 2 × Flux Block. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests flux_storage"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
