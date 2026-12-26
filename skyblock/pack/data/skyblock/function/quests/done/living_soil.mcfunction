execute if score @s sq.living_soil matches 1.. run return 0
scoreboard players set @s sq.living_soil 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"It moves","color":"yellow"},{"text":". Reward: 40 XP, 8 × Slime Ball. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
