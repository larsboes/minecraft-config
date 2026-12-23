execute if score @s quests.archaeology matches 1.. run return 0
scoreboard players set @s quests.archaeology 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Brush & Discover","color":"yellow"},{"text":". Reward: 40 XP, 6 × Emerald. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/trigger quests set 1"}}]
