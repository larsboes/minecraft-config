execute if score @s quests.waystones matches 1.. run return 0
scoreboard players set @s quests.waystones 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Lodestone Travel","color":"yellow"},{"text":". Reward: 60 XP, 1 × Compass, 4 × Emerald. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/trigger quests set 1"}}]
