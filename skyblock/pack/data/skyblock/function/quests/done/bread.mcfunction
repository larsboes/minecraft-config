execute if score @s sq.bread matches 1.. run return 0
scoreboard players set @s sq.bread 1
function skyblock:quests/had/bread
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Daily bread","color":"yellow"},{"text":". Reward: 20 XP, 1 coin, 32 × Bone Meal. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests bread"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
