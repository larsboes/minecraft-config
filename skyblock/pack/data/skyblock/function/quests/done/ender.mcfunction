execute if score @s sq.ender matches 1.. run return 0
scoreboard players set @s sq.ender 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Pearls on branches","color":"yellow"},{"text":". Reward: 120 XP, 32 × Arrow. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
