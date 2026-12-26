execute if score @s sq.buses matches 1.. run return 0
scoreboard players set @s sq.buses 1
function skyblock:quests/had/buses
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"In and out","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 4 × Hopper. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests buses"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
