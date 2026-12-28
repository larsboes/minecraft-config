execute if score @s sq.disassembler matches 1.. run return 0
scoreboard players set @s sq.disassembler 1
function skyblock:quests/had/disassembler
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"One tool for all","color":"yellow"},{"text":". Reward: 150 XP, 8 coins, 16 × Bottle o' Enchanting or 2 × Atomic Alloy or 8 × Diamond. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests disassembler"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
