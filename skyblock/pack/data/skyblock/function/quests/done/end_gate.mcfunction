execute if score @s sq.end_gate matches 1.. run return 0
scoreboard players set @s sq.end_gate 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"A door in the void","color":"yellow"},{"text":". Reward: 120 XP, 8 × Ender Pearl. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
