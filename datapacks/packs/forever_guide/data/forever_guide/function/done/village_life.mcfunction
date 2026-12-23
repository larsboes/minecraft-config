execute if score @s quests.village_life matches 1.. run return 0
scoreboard players set @s quests.village_life 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Village Life","color":"yellow"},{"text":". Reward: 50 XP, 4 × Emerald. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/trigger quests set 1"}}]
