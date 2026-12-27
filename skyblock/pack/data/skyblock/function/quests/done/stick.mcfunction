execute if score @s sq.stick matches 1.. run return 0
scoreboard players set @s sq.stick 1
function skyblock:quests/had/stick
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Build it wide","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 64 × Oak Planks. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests stick"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
