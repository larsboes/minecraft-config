execute if score @s sq.stone matches 1.. run return 0
scoreboard players set @s sq.stone 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Stone from leaves","color":"yellow"},{"text":". Reward: 20 XP, 8 × Bread. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
