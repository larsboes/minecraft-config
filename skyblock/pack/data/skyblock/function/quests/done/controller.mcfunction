execute if score @s sq.controller matches 1.. run return 0
scoreboard players set @s sq.controller 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"A network","color":"yellow"},{"text":". Reward: 90 XP, 32 × Glowstone Dust. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
