execute if score @s sq.atomic matches 1.. run return 0
scoreboard players set @s sq.atomic 1
function skyblock:quests/had/atomic
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Alloys of the future","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 8 × Reinforced Alloy. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests atomic"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
