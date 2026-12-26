execute if score @s sq.soup matches 1.. run return 0
scoreboard players set @s sq.soup 1
function skyblock:quests/had/soup
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Five a day","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 8 × Golden Carrot. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests soup"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
