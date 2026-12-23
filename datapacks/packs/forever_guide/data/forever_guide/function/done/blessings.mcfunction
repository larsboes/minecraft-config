execute if score @s quests.blessings matches 1.. run return 0
scoreboard players set @s quests.blessings 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Relic Books","color":"yellow"},{"text":". Reward: 60 XP, 16 × Lapis Lazuli, 4 × Bottle o' Enchanting. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/trigger quests set 1"}}]
