execute if score @s quests.nether matches 1.. run return 0
scoreboard players set @s quests.nether 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Into the Nether","color":"yellow"},{"text":". Reward: 100 XP, 8 × Gold Ingot. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/trigger quests set 1"}}]
