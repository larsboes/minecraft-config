execute if score @s sq.crown matches 1.. run return 0
scoreboard players set @s sq.crown 1
function skyblock:quests/had/crown
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Crown of the Sky","color":"yellow"},{"text":". Reward: 1000 XP, 50 coins, 8 × Enchanted Golden Apple, 64 × Firework Rocket. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests crown"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
