execute if score @s sq.factory_style matches 1.. run return 0
scoreboard players set @s sq.factory_style 1
function skyblock:quests/had/factory_style
function skyblock:quests/goal
tellraw @s [{"text":"Quest done: ","color":"gold"},{"text":"Industrial base","color":"yellow"},{"text":". Reward: 40 XP, 2 coins, 16 × Factory Block. ","color":"gray"},{"text":"[Claim]","color":"aqua","underlined":true,"click_event":{"action":"run_command","command":"/quests factory_style"}},{"text":" ","color":"white"},{"text":"[Quest Map]","color":"green","underlined":true,"click_event":{"action":"run_command","command":"/quests"}}]
