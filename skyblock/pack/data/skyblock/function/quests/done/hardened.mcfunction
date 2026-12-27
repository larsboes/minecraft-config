execute if score @s sq.hardened matches 1.. run return 0
scoreboard players set @s sq.hardened 1
function skyblock:quests/had/hardened
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Second gear","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 8 × Steel Energized. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests hardened"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
