execute if score @s sq.living_soil matches 1.. run return 0
scoreboard players set @s sq.living_soil 1
function skyblock:quests/had/living_soil
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"It moves","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 8 × Slime Ball. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests living_soil"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
