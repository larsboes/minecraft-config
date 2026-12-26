execute if score @s sq.cube matches 1.. run return 0
scoreboard players set @s sq.cube 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"The missing meteorite","color":"yellow"},{"text":". Reward: 90 XP, 8 × Experience Bottle. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
