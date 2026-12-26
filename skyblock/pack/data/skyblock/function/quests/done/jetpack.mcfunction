execute if score @s sq.jetpack matches 1.. run return 0
scoreboard players set @s sq.jetpack 1
function skyblock:quests/had/jetpack
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Up, up and away","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 32 × Feather. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests jetpack"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
