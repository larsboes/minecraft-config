execute if score @s sq.copper matches 1.. run return 0
scoreboard players set @s sq.copper 1
function skyblock:quests/had/copper
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Copper canopy","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 16 × Redstone Dust. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests copper"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
