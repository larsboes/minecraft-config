execute if score @s sq.pot_rank matches 1.. run return 0
scoreboard players set @s sq.pot_rank 1
function skyblock:quests/had/pot_rank
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Room for more","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 4 × Gold Ingot. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests pot_rank"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
