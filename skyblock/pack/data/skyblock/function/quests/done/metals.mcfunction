execute if score @s sq.metals matches 1.. run return 0
scoreboard players set @s sq.metals 1
function skyblock:quests/had/metals
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Heavy metal","color":"yellow"},{"text":". Reward: 200 XP, 10 coins, 16 × Bottle o' Enchanting or 1 × Netherite Ingot or 8 × Diamond. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests metals"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
