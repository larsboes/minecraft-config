execute if score @s sq.gems matches 1.. run return 0
scoreboard players set @s sq.gems 1
function skyblock:quests/had/gems
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Shiny","color":"yellow"},{"text":". Reward: 200 XP, 10 coins, 16 × Bottle o' Enchanting or 1 × Totem of Undying or 16 × Emerald. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests gems"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
