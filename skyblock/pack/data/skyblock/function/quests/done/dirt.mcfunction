execute if score @s sq.dirt matches 1.. run return 0
scoreboard players set @s sq.dirt 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"More ground","color":"yellow"},{"text":". Reward: 20 XP, 8 × Bone Meal. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
