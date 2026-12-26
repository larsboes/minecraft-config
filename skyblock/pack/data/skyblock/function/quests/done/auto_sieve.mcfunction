execute if score @s sq.auto_sieve matches 1.. run return 0
scoreboard players set @s sq.auto_sieve 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Rubble in, ore out","color":"yellow"},{"text":". Reward: 60 XP, 4 × Hopper. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
