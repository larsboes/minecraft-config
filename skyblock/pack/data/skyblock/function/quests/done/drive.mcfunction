execute if score @s sq.drive matches 1.. run return 0
scoreboard players set @s sq.drive 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"One chest for everything","color":"yellow"},{"text":". Reward: 90 XP, 2 × Diamond. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
