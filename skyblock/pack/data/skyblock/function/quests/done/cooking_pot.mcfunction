execute if score @s sq.cooking_pot matches 1.. run return 0
scoreboard players set @s sq.cooking_pot 1
function skyblock:quests/had/cooking_pot
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Something is cooking","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 16 × Bowl. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests cooking_pot"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
