execute if score @s sq.pot matches 1.. run return 0
scoreboard players set @s sq.pot 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Trees in pots","color":"yellow"},{"text":". Reward: 40 XP, 16 × Clay Ball. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
