execute if score @s sq.furnator matches 1.. run return 0
scoreboard players set @s sq.furnator 1
function skyblock:quests/had/furnator
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Burn everything","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 32 × Coal. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests furnator"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
