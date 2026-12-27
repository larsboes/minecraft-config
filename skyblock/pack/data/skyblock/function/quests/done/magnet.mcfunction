execute if score @s sq.magnet matches 1.. run return 0
scoreboard players set @s sq.magnet 1
function skyblock:quests/had/magnet
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Magnetic","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 4 × Ender Pearl. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests magnet"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
