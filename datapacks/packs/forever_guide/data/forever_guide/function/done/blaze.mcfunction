execute if score @s quests.blaze matches 1.. run return 0
scoreboard players set @s quests.blaze 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Blaze & Brewing","color":"yellow"},{"text":". Reward: 120 XP, 12 × Glass Bottle, 6 × Emerald. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/trigger quests set 1"}}]
