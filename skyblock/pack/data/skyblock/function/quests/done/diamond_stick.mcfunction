execute if score @s sq.diamond_stick matches 1.. run return 0
scoreboard players set @s sq.diamond_stick 1
function skyblock:quests/had/diamond_stick
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Master builder","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 32 × Block of Quartz. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests diamond_stick"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
