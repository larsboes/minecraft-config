execute if score @s sq.infuser matches 1.. run return 0
scoreboard players set @s sq.infuser 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Infusion","color":"yellow"},{"text":". Reward: 60 XP, 32 × Redstone. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
