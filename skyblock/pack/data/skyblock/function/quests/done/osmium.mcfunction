execute if score @s sq.osmium matches 1.. run return 0
scoreboard players set @s sq.osmium 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Osmium orchard","color":"yellow"},{"text":". Reward: 40 XP, 8 × Iron Ingot. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
