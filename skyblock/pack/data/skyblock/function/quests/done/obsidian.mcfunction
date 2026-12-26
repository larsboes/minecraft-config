execute if score @s sq.obsidian matches 1.. run return 0
scoreboard players set @s sq.obsidian 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Black bark","color":"yellow"},{"text":". Reward: 40 XP, 1 × Flint And Steel. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
