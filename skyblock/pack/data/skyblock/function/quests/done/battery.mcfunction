execute if score @s sq.battery matches 1.. run return 0
scoreboard players set @s sq.battery 1
function skyblock:quests/had/battery
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Saved for later","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 32 × Redstone Dust. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests battery"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
