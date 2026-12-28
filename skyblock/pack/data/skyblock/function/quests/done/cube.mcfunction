execute if score @s sq.cube matches 1.. run return 0
scoreboard players set @s sq.cube 1
function skyblock:quests/had/cube
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"The missing meteorite","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 8 × Bottle o' Enchanting. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests cube"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
