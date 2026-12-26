execute if score @s sq.copper matches 1.. run return 0
scoreboard players set @s sq.copper 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Copper canopy","color":"yellow"},{"text":". Reward: 40 XP, 16 × Redstone. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
