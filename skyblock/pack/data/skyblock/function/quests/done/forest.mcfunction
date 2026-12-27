execute if score @s sq.forest matches 1.. run return 0
scoreboard players set @s sq.forest 1
function skyblock:quests/had/forest
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"The whole forest","color":"yellow"},{"text":". Reward: 1000 XP, 50 coins, 4 × Enchanted Golden Apple, 4 × Netherite Ingot. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests forest"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
