execute if score @s sq.auto_hammer matches 1.. run return 0
scoreboard players set @s sq.auto_hammer 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Hands off","color":"yellow"},{"text":". Reward: 60 XP, 64 × Cobblestone. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
