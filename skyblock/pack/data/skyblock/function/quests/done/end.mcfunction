execute if score @s sq.end matches 1.. run return 0
scoreboard players set @s sq.end 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"The End","color":"yellow"},{"text":". Reward: 120 XP, 8 × Diamond. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
