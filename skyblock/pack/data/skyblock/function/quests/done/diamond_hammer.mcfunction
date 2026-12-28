execute if score @s sq.diamond_hammer matches 1.. run return 0
scoreboard players set @s sq.diamond_hammer 1
function skyblock:quests/had/diamond_hammer
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Hammer of dreams","color":"yellow"},{"text":". Reward: 100 XP, 5 coins, 8 × Bottle o' Enchanting. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests diamond_hammer"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
