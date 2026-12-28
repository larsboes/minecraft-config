execute if score @s sq.compost matches 1.. run return 0
scoreboard players set @s sq.compost 1
function skyblock:quests/had/compost
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Fallen leaves","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 16 × Bone Meal. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests compost"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
