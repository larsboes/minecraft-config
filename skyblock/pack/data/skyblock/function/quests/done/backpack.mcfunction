execute if score @s sq.backpack matches 1.. run return 0
scoreboard players set @s sq.backpack 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Room to carry","color":"yellow"},{"text":". Reward: 20 XP, 8 × Cooked Beef. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
