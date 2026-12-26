execute if score @s sq.iron matches 1.. run return 0
scoreboard players set @s sq.iron 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Metal fruit","color":"yellow"},{"text":". Reward: 20 XP, 16 × Torch. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
