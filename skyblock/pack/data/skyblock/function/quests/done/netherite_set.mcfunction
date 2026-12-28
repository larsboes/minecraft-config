execute if score @s sq.netherite_set matches 1.. run return 0
scoreboard players set @s sq.netherite_set 1
function skyblock:quests/had/netherite_set
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Dressed for anything","color":"yellow"},{"text":". Reward: 300 XP, 15 coins, 1 × Enchanted Golden Apple or 1 × Totem of Undying or 2 × Netherite Ingot. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests netherite_set"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
