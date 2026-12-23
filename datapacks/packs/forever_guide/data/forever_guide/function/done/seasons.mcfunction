execute if score @s quests.seasons matches 1.. run return 0
scoreboard players set @s quests.seasons 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Seasons","color":"yellow"},{"text":". Reward: 10 XP. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/trigger quests set 1"}}]
