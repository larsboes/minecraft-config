execute if score @s sq.earth_core matches 1.. run return 0
scoreboard players set @s sq.earth_core 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Core of Earth","color":"yellow"},{"text":". Reward: 300 XP, 16 × Experience Bottle. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
