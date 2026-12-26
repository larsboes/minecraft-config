execute if score @s sq.steel matches 1.. run return 0
scoreboard players set @s sq.steel 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Steel","color":"yellow"},{"text":". Reward: 60 XP, 32 × Coal. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
