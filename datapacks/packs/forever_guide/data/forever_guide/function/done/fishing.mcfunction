execute if score @s quests.fishing matches 1.. run return 0
scoreboard players set @s quests.fishing 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Tide Fishing","color":"yellow"},{"text":". Reward: 40 XP, 8 × Raw Cod. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/trigger quests set 1"}}]
