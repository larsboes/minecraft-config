execute if score @s sq.ghast matches 1.. run return 0
scoreboard players set @s sq.ghast 1
function skyblock:quests/had/ghast
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Tears of joy","color":"yellow"},{"text":". Reward: 120 XP, 6 coins, 8 × Glass Bottle. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests ghast"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
