execute if score @s sq.smelter matches 1.. run return 0
scoreboard players set @s sq.smelter 1
function skyblock:quests/had/smelter
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Furnace without coal","color":"yellow"},{"text":". Reward: 60 XP, 3 coins, 32 × Glass. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests smelter"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
