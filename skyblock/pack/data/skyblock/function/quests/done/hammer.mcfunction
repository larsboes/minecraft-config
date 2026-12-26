execute if score @s sq.hammer matches 1.. run return 0
scoreboard players set @s sq.hammer 1
function skyblock:quests/had/hammer
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Hammer time","color":"yellow"},{"text":". Reward: 20 XP, 1 coin, 1 × Lava Bucket. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests hammer"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
