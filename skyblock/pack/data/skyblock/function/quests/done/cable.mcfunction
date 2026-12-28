execute if score @s sq.cable matches 1.. run return 0
scoreboard players set @s sq.cable 1
function skyblock:quests/had/cable
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Longer reach","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 16 × Redstone Dust. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests cable"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
