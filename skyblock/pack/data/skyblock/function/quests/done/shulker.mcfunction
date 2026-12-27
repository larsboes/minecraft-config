execute if score @s sq.shulker matches 1.. run return 0
scoreboard players set @s sq.shulker 1
function skyblock:quests/had/shulker
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"The box that remembers","color":"yellow"},{"text":". Reward: 150 XP, 8 coins, 2 × Shulker Shell. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests shulker"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
