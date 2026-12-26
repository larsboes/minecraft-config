execute if score @s sq.enrichment matches 1.. run return 0
scoreboard players set @s sq.enrichment 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"More from every leaf","color":"yellow"},{"text":". Reward: 60 XP, 4 × Slime Ball. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/quests"}}]
