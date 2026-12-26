execute if score @s sq.hammer matches 1.. run return 0
scoreboard players set @s sq.hammer 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Hammer time","color":"yellow"},{"text":". Reward: 20 XP, 1 × Lava Bucket. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
