execute if score @s quests.farm_free_greens matches 1.. run return 0
scoreboard players set @s quests.farm_free_greens 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Goods Without Farms","color":"yellow"},{"text":". Reward: 60 XP, 8 × Emerald, 16 × Bone Meal. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/trigger quests set 1"}}]
