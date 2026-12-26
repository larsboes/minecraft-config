execute if score @s sq.soil matches 1.. run return 0
scoreboard players set @s sq.soil 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Good dirt","color":"yellow"},{"text":". Reward: 40 XP, 4 × Bone Block. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
