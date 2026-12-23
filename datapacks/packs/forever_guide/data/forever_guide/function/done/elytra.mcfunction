execute if score @s quests.elytra matches 1.. run return 0
scoreboard players set @s quests.elytra 1
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Wings of the End","color":"yellow"},{"text":". Reward: 250 XP, 32 × Firework Rocket. ","color":"gray"},{"text":"[Open the Quest Book]","color":"green","click_event":{"action":"run_command","command":"/trigger quests set 1"}}]
