execute if score @s sq.leather matches 1.. run return 0
scoreboard players set @s sq.leather 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"No cows harmed","color":"yellow"},{"text":". Reward: 40 XP, 8 × Golden Carrot. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
