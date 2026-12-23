execute if score @s quests.sacks matches 1.. run return 0
scoreboard players set @s quests.sacks 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Universal Sack","color":"yellow"},{"text":". Reward: 30 XP, 16 × Torch. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/trigger quests set 1"}}]
