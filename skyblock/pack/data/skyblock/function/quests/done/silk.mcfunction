execute if score @s sq.silk matches 1.. run return 0
scoreboard players set @s sq.silk 1
function skyblock:quests/had/silk
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Silk without spiders","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 8 × White Wool. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests silk"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
