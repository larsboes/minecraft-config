execute if score @s sq.soul matches 1.. run return 0
scoreboard players set @s sq.soul 1
function skyblock:quests/had/soul
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Lost souls","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 8 × Nether Wart. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests soul"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
