execute if score @s sq.crook matches 1.. run return 0
scoreboard players set @s sq.crook 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"By hook or by crook","color":"yellow"},{"text":". Reward: 20 XP, 16 × Bone Meal. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
