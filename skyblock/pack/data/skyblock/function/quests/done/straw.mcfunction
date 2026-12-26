execute if score @s sq.straw matches 1.. run return 0
scoreboard players set @s sq.straw 1
function skyblock:quests/had/straw
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Last straw","color":"yellow"},{"text":". Reward: 30 XP, 2 coins, 8 × Rope. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests straw"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
