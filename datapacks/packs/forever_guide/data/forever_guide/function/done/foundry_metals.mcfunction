execute if score @s quests.foundry_metals matches 1.. run return 0
scoreboard players set @s quests.foundry_metals 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Metals Without Farms","color":"yellow"},{"text":". Reward: 100 XP, 12 × Emerald, 8 × Iron Ingot. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/trigger quests set 1"}}]
