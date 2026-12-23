execute if score @s quests.granary matches 1.. run return 0
scoreboard players set @s quests.granary 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Granary","color":"yellow"},{"text":". Reward: 40 XP, 2 × Chest, 16 × Oak Log. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/trigger quests set 1"}}]
