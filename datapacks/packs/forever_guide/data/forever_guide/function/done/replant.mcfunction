execute if score @s quests.replant matches 1.. run return 0
scoreboard players set @s quests.replant 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Auto Replant","color":"yellow"},{"text":". Reward: 20 XP, 8 × Bone Meal. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/trigger quests set 1"}}]
