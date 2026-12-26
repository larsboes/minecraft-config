execute if score @s sq.autocraft matches 1.. run return 0
scoreboard players set @s sq.autocraft 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Autocrafting","color":"yellow"},{"text":". Reward: 90 XP, 8 × Glowstone. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
