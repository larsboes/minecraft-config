execute if score @s sq.island matches 1.. run return 0
scoreboard players set @s sq.island 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"New neighbours","color":"yellow"},{"text":". Reward: 40 XP, 2 × Lead. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
