execute if score @s sq.sleep matches 1.. run return 0
scoreboard players set @s sq.sleep 1
function skyblock:quests/had/sleep
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"A place to rest","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 16 × Torch. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests sleep"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
