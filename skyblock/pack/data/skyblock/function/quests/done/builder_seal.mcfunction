execute if score @s sq.builder_seal matches 1.. run return 0
scoreboard players set @s sq.builder_seal 1
function skyblock:quests/had/builder_seal
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Seal of the Builder","color":"yellow"},{"text":". Reward: 300 XP, 15 coins, 32 × Bottle o' Enchanting or 4 × Golden Apple or 8 × Diamond. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests builder_seal"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
