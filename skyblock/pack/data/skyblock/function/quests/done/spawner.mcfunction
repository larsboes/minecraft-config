execute if score @s sq.spawner matches 1.. run return 0
scoreboard players set @s sq.spawner 1
function skyblock:quests/had/spawner
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Monsters on order","color":"yellow"},{"text":". Reward: 200 XP, 10 coins, 16 × Sugar or 1 × Blaze Spawn Egg or 1 × Slime Spawn Egg. ","color":"gray"},{"text":"[Choose]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests spawner"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
