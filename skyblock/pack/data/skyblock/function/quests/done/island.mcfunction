execute if score @s sq.island matches 1.. run return 0
scoreboard players set @s sq.island 1
function skyblock:quests/had/island
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"New neighbours","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 2 × Lead or 8 × Egg or 8 × Hay Block. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests island"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
