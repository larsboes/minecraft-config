execute if score @s quests.netherite matches 1.. run return 0
scoreboard players set @s quests.netherite 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Netherite","color":"yellow"},{"text":". Reward: 250 XP, 16 × Emerald, 2 × Golden Apple. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/trigger quests set 1"}}]
