execute if score @s quests.diamonds matches 1.. run return 0
scoreboard players set @s quests.diamonds 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Deep Delves","color":"yellow"},{"text":". Reward: 80 XP, 1 × Golden Apple. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/trigger quests set 1"}}]
