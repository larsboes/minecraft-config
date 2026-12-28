execute if score @s sq.certus matches 1.. run return 0
scoreboard players set @s sq.certus 1
function skyblock:quests/had/certus
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Certus without meteorites","color":"yellow"},{"text":". Reward: 90 XP, 5 coins, 16 × Nether Quartz. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests certus"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
