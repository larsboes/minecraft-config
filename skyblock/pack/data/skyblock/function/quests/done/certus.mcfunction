execute if score @s sq.certus matches 1.. run return 0
scoreboard players set @s sq.certus 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Certus without meteorites","color":"yellow"},{"text":". Reward: 90 XP, 16 × Quartz. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
