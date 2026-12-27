execute if score @s sq.end_gate matches 1.. run return 0
scoreboard players set @s sq.end_gate 1
function skyblock:quests/had/end_gate
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"A door in the void","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 8 × Ender Pearl. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests end_gate"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
