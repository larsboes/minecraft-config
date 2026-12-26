execute if score @s sq.eye matches 1.. run return 0
scoreboard players set @s sq.eye 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"It blinks","color":"yellow"},{"text":". Reward: 120 XP, 2 × Golden Apple. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
